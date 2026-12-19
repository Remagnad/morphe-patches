package ue;

import android.content.ComponentName;
import android.content.Context;
import android.widget.Toast;
import androidx.databinding.ObservableArrayMap;
import com.android.systemui.shared.recents.model.Task;
import com.honeyspace.common.log.LogTag;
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
public final class o implements v0, LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final CoroutineScope f23929e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final CoroutineDispatcher f23930h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final fe.b f23931i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final Context f23932j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final String f23933k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final ObservableArrayMap f23934l;

    @Inject
    public o(CoroutineScope coroutineScope, CoroutineDispatcher coroutineDispatcher, CoroutineDispatcher coroutineDispatcher2, fe.b bVar, @ApplicationContext Context context) {
        gi.k.m(coroutineScope, "scope");
        gi.k.m(coroutineDispatcher, "mainDispatcher");
        gi.k.m(coroutineDispatcher2, "defaultDispatcher");
        gi.k.m(bVar, "internalTaskLockRepository");
        gi.k.m(context, "context");
        this.f23929e = coroutineScope;
        this.f23930h = coroutineDispatcher;
        this.f23931i = bVar;
        this.f23932j = context;
        this.f23933k = "InternalTaskLock";
        this.f23934l = new ObservableArrayMap();
        BuildersKt__Builders_commonKt.launch$default(coroutineScope, null, null, new k(this, null), 3, null);
    }

    public static String i(Task task) {
        ComponentName component = task.key.baseIntent.getComponent();
        String strFlattenToString = component != null ? component.flattenToString() : null;
        return strFlattenToString == null ? "" : strFlattenToString;
    }

    public static String j(Task task) {
        return i(task) + "/+/" + task.key.userId;
    }

    public static boolean k(ObservableArrayMap observableArrayMap, Task task) {
        List list = (List) observableArrayMap.get(Integer.valueOf(task.key.userId));
        if (list != null) {
            return list.contains(task.key.getPackageName());
        }
        return false;
    }

    public static boolean l(ObservableArrayMap observableArrayMap, Task task) {
        if (task.key.baseIntent.getComponent() != null) {
            List list = (List) observableArrayMap.get(Integer.valueOf(task.key.userId));
            if (list != null ? list.contains(i(task)) : false) {
                return true;
            }
        }
        return false;
    }

    @Override // ue.v0
    public final boolean a(List list) {
        gi.k.m(list, "tasks");
        if (list.isEmpty()) {
            return false;
        }
        Iterator it = list.iterator();
        while (it.hasNext()) {
            Task task = (Task) it.next();
            ObservableArrayMap observableArrayMap = this.f23934l;
            if (l(observableArrayMap, task) || k(observableArrayMap, task)) {
                return true;
            }
        }
        return false;
    }

    @Override // ue.v0
    public final void b(ArrayList arrayList) {
        gi.k.m(arrayList, "taskData");
    }

    @Override // ue.v0
    public final void c(List list, boolean z2) {
        gi.k.m(list, "tasks");
        ArrayList<mm.f> arrayList = new ArrayList();
        Iterator it = list.iterator();
        while (it.hasNext()) {
            Task task = (Task) it.next();
            ObservableArrayMap observableArrayMap = this.f23934l;
            mm.f fVar = k(observableArrayMap, task) ? new mm.f(task, task.key.getPackageName() + "/+/" + task.key.userId) : l(observableArrayMap, task) ? new mm.f(task, j(task)) : null;
            if (fVar != null) {
                arrayList.add(fVar);
            }
        }
        for (mm.f fVar2 : arrayList) {
            BuildersKt__Builders_commonKt.launch$default(this.f23929e, null, null, new m(this, (String) fVar2.f17967h, z2, (Task) fVar2.f17966e, null), 3, null);
        }
    }

    @Override // ue.v0
    public final void d(List list, hc.c cVar) {
        ObservableArrayMap observableArrayMap;
        gi.k.m(list, "tasks");
        ArrayList arrayList = new ArrayList();
        Iterator it = list.iterator();
        while (true) {
            boolean zHasNext = it.hasNext();
            observableArrayMap = this.f23934l;
            boolean z2 = false;
            if (!zHasNext) {
                break;
            }
            Object next = it.next();
            Task task = (Task) next;
            if (task.key.baseIntent.getComponent() != null) {
                if (!(l(observableArrayMap, task) || k(observableArrayMap, task))) {
                    z2 = true;
                }
            }
            if (z2) {
                arrayList.add(next);
            }
        }
        Iterator it2 = arrayList.iterator();
        while (it2.hasNext()) {
            BuildersKt__Builders_commonKt.launch$default(this.f23929e, null, null, new l(this, (Task) it2.next(), null), 3, null);
        }
        Object[] objArr = {Integer.valueOf(observableArrayMap.size())};
        Context context = this.f23932j;
        gi.k.m(context, "context");
        tf.d dVar = new tf.d(context);
        tf.a aVar = new tf.a();
        aVar.f23049a = "# Locked";
        aVar.f23050b = objArr;
        tf.d.a(dVar, aVar);
    }

    @Override // ue.v0
    public final void e(q qVar) {
        this.f23934l.addOnMapChangedCallback(new n(this, qVar));
    }

    @Override // ue.v0
    public final int f(ArrayList arrayList) {
        gi.k.m(arrayList, "taskData");
        Iterator it = arrayList.iterator();
        int i6 = 0;
        while (it.hasNext()) {
            if (a(((ee.b) it.next()).f9705a)) {
                i6++;
            }
        }
        return i6;
    }

    @Override // ue.v0
    public final void g(String str) {
        Context context = this.f23932j;
        Toast.makeText(context, context.getString(R.string.task_option_task_unlock_toast, str), 1).show();
        Object[] objArr = {Integer.valueOf(this.f23934l.size())};
        tf.d dVar = new tf.d(context);
        tf.a aVar = new tf.a();
        aVar.f23049a = "# Locked";
        aVar.f23050b = objArr;
        tf.d.a(dVar, aVar);
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f23933k;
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
            Task task = (Task) it.next();
            if (list.contains(task.key.getPackageName()) || list.contains(i(task))) {
                return true;
            }
        }
        return false;
    }
}
