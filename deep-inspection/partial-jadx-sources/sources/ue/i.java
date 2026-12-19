package ue;

import android.content.Context;
import android.content.IntentFilter;
import android.os.UserHandle;
import android.os.UserManager;
import android.widget.Toast;
import androidx.databinding.ObservableArrayMap;
import com.android.systemui.shared.launcher.RemoteCallbackCompat;
import com.android.systemui.shared.recents.model.Task;
import com.android.systemui.shared.system.ActivityManagerWrapper;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.sec.android.app.launcher.R;
import dagger.hilt.android.qualifiers.ApplicationContext;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import javax.inject.Inject;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineDispatcher;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class i implements v0, LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final CoroutineScope f23866e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final CoroutineDispatcher f23867h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final CoroutineDispatcher f23868i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final Context f23869j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final String f23870k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final ActivityManagerWrapper f23871l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final ObservableArrayMap f23872m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final UserManager f23873n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public int f23874o;

    @Inject
    public i(CoroutineScope coroutineScope, CoroutineDispatcher coroutineDispatcher, CoroutineDispatcher coroutineDispatcher2, @ApplicationContext Context context) {
        gi.k.m(coroutineScope, "scope");
        gi.k.m(coroutineDispatcher, "mainDispatcher");
        gi.k.m(coroutineDispatcher2, "defaultDispatcher");
        gi.k.m(context, "context");
        this.f23866e = coroutineScope;
        this.f23867h = coroutineDispatcher;
        this.f23868i = coroutineDispatcher2;
        this.f23869j = context;
        this.f23870k = "DedicatedRamZoneTaskLock";
        ActivityManagerWrapper activityManagerWrapper = ActivityManagerWrapper.getInstance();
        this.f23871l = activityManagerWrapper;
        this.f23872m = new ObservableArrayMap();
        Object systemService = context.getSystemService((Class<Object>) UserManager.class);
        gi.k.k(systemService, "null cannot be cast to non-null type android.os.UserManager");
        this.f23873n = (UserManager) systemService;
        this.f23874o = -1;
        f.h0 h0Var = new f.h0(6, this);
        activityManagerWrapper.registerDedicatedCallback(new RemoteCallbackCompat(new n0.f(9, this)), 1);
        LogTagBuildersKt.info(this, "registerUserChangedReceiver");
        context.registerReceiver(h0Var, new IntentFilter("android.intent.action.USER_FOREGROUND"), 2);
        BuildersKt__Builders_commonKt.launch$default(coroutineScope, coroutineDispatcher, null, new b(this, null), 2, null);
    }

    public static final ArrayList i(i iVar, List list) {
        iVar.getClass();
        ArrayList arrayList = new ArrayList(cn.n.u0(list, 10));
        Iterator it = list.iterator();
        while (it.hasNext()) {
            arrayList.add(Integer.valueOf(((UserHandle) it.next()).semGetIdentifier()));
        }
        return arrayList;
    }

    public static final androidx.collection.b j(i iVar, ActivityManagerWrapper activityManagerWrapper, ArrayList arrayList) {
        ArrayList arrayList2;
        iVar.getClass();
        androidx.collection.b bVar = new androidx.collection.b();
        Iterator it = arrayList.iterator();
        while (it.hasNext()) {
            int iIntValue = ((Number) it.next()).intValue();
            Integer numValueOf = Integer.valueOf(iIntValue);
            List longLiveTaskIdsForUser = activityManagerWrapper.getLongLiveTaskIdsForUser(iIntValue);
            if (longLiveTaskIdsForUser != null) {
                arrayList2 = new ArrayList();
                for (Object obj : longLiveTaskIdsForUser) {
                    gi.k.k(obj, "null cannot be cast to non-null type kotlin.Int");
                    arrayList2.add(Integer.valueOf(((Integer) obj).intValue()));
                }
            } else {
                arrayList2 = new ArrayList();
            }
            bVar.put(numValueOf, arrayList2);
        }
        return bVar;
    }

    @Override // ue.v0
    public final boolean a(List list) {
        gi.k.m(list, "tasks");
        if (!list.isEmpty()) {
            Iterator it = list.iterator();
            while (it.hasNext()) {
                if (l((Task) it.next())) {
                    return true;
                }
            }
        }
        return false;
    }

    @Override // ue.v0
    public final void b(ArrayList arrayList) {
        gi.k.m(arrayList, "taskData");
        int iK = k();
        Context context = this.f23869j;
        Toast.makeText(context, context.getResources().getQuantityString(R.plurals.task_option_dedicated_app_toast, iK, Integer.valueOf(iK)), 1).show();
        Object[] objArr = {Integer.valueOf(k())};
        tf.d dVar = new tf.d(context);
        tf.a aVar = new tf.a();
        aVar.f23049a = "# Keep opened";
        aVar.f23050b = objArr;
        tf.d.a(dVar, aVar);
    }

    @Override // ue.v0
    public final void c(List list, boolean z2) {
        gi.k.m(list, "tasks");
        BuildersKt__Builders_commonKt.launch$default(this.f23866e, null, null, new e(list, this, z2, null), 3, null);
    }

    @Override // ue.v0
    public final void d(List list, hc.c cVar) {
        gi.k.m(list, "tasks");
        BuildersKt__Builders_commonKt.launch$default(this.f23866e, null, null, new d(list, this, cVar, null), 3, null);
    }

    @Override // ue.v0
    public final void e(q qVar) {
        this.f23872m.addOnMapChangedCallback(new h(this, qVar));
    }

    @Override // ue.v0
    public final int f(ArrayList arrayList) {
        gi.k.m(arrayList, "taskData");
        return k();
    }

    @Override // ue.v0
    public final void g(String str) {
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f23870k;
    }

    @Override // ue.v0
    public final boolean h(List list, List list2) {
        gi.k.m(list, "lockedTasks");
        gi.k.m(list2, "tasks");
        if (list2.isEmpty()) {
            return false;
        }
        Iterator it = list2.iterator();
        while (it.hasNext()) {
            if (list.contains(Integer.valueOf(((Task) it.next()).key.f4893id))) {
                return true;
            }
        }
        return false;
    }

    public final int k() {
        List<String> longLiveProcesses = this.f23871l.getLongLiveProcesses();
        if (longLiveProcesses != null) {
            return longLiveProcesses.size();
        }
        return 0;
    }

    public final boolean l(Task task) {
        List list = (List) this.f23872m.get(Integer.valueOf(task.key.userId));
        if (list != null) {
            return list.contains(Integer.valueOf(task.key.f4893id));
        }
        return false;
    }
}
