package f9;

import android.content.ComponentName;
import android.content.Context;
import android.content.SharedPreferences;
import com.honeyspace.sdk.UserHandleWrapper;
import com.honeyspace.sdk.source.entity.ComponentKey;
import dagger.hilt.android.qualifiers.ApplicationContext;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import javax.inject.Inject;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlinx.coroutines.flow.MutableSharedFlow;
import kotlinx.coroutines.flow.SharedFlowKt;
import kotlinx.coroutines.sync.Mutex;
import kotlinx.coroutines.sync.MutexKt;

/* JADX INFO: loaded from: classes.dex */
public final class j {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f10574a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final String f10575b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final String f10576c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final int f10577d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Mutex f10578e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public List f10579f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public List f10580g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final MutableSharedFlow f10581h;

    @Inject
    public j(@ApplicationContext Context context) {
        gi.k.m(context, "context");
        this.f10574a = context;
        this.f10575b = "pref_app_search_history";
        this.f10576c = "pref_bnr_app_search_history";
        this.f10577d = 20;
        this.f10578e = MutexKt.Mutex$default(false, 1, null);
        this.f10579f = new ArrayList();
        this.f10580g = new ArrayList();
        this.f10581h = SharedFlowKt.MutableSharedFlow$default(0, 0, null, 7, null);
        List list = this.f10579f;
        ArrayList arrayListC = c("pref_app_search_history");
        list.addAll(arrayListC.subList(0, Math.min(arrayListC.size(), 20)));
        List list2 = this.f10580g;
        ArrayList arrayListC2 = c("pref_bnr_app_search_history");
        list2.addAll(arrayListC2.subList(0, Math.min(arrayListC2.size(), 20)));
    }

    public static final void a(j jVar, ComponentKey componentKey, long j10) {
        SharedPreferences.Editor editorEdit = jVar.f10574a.getSharedPreferences(jVar.f10575b, 0).edit();
        editorEdit.putLong(componentKey.getComponentName().flattenToShortString() + "#" + UserHandleWrapper.INSTANCE.getIdentifier(componentKey.getUser()), j10);
        editorEdit.apply();
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    public final Object b(int i6, Continuation continuation) {
        g gVar;
        Mutex mutex;
        if (continuation instanceof g) {
            gVar = (g) continuation;
            int i10 = gVar.f10535l;
            if ((i10 & Integer.MIN_VALUE) != 0) {
                gVar.f10535l = i10 - Integer.MIN_VALUE;
            } else {
                gVar = new g(this, continuation);
            }
        } else {
            gVar = new g(this, continuation);
        }
        Object obj = gVar.f10533j;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i11 = gVar.f10535l;
        if (i11 == 0) {
            uh.a.l0(obj);
            gVar.f10530e = this;
            mutex = this.f10578e;
            gVar.f10531h = mutex;
            gVar.f10532i = i6;
            gVar.f10535l = 1;
            if (mutex.lock(null, gVar) == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i11 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            i6 = gVar.f10532i;
            Mutex mutex2 = gVar.f10531h;
            j jVar = gVar.f10530e;
            uh.a.l0(obj);
            mutex = mutex2;
            this = jVar;
        }
        try {
            if (this.f10579f.isEmpty() && this.f10580g.isEmpty()) {
                nm.o oVar = nm.o.f18313e;
                mutex.unlock(null);
                return oVar;
            }
            ArrayList arrayList = new ArrayList();
            arrayList.addAll(this.f10579f);
            arrayList.addAll(this.f10580g);
            HashSet hashSet = new HashSet();
            ArrayList arrayList2 = new ArrayList();
            for (Object obj2 : arrayList) {
                if (hashSet.add((ComponentKey) ((mm.f) obj2).f17966e)) {
                    arrayList2.add(obj2);
                }
            }
            List listSubList = arrayList.subList(0, Math.min(i6, arrayList.size()));
            mutex.unlock(null);
            return listSubList;
        } catch (Throwable th2) {
            mutex.unlock(null);
            throw th2;
        }
    }

    public final ArrayList c(String str) {
        int i6;
        SharedPreferences sharedPreferences = this.f10574a.getSharedPreferences(str, 0);
        ArrayList arrayList = new ArrayList();
        Map<String, ?> all = sharedPreferences.getAll();
        gi.k.l(all, "this.all");
        int size = all.size();
        List listO = nm.o.f18313e;
        if (size != 0) {
            Iterator<Map.Entry<String, ?>> it = all.entrySet().iterator();
            if (it.hasNext()) {
                Map.Entry<String, ?> next = it.next();
                if (it.hasNext()) {
                    ArrayList arrayList2 = new ArrayList(all.size());
                    arrayList2.add(new mm.f(next.getKey(), next.getValue()));
                    do {
                        Map.Entry<String, ?> next2 = it.next();
                        arrayList2.add(new mm.f(next2.getKey(), next2.getValue()));
                    } while (it.hasNext());
                    listO = arrayList2;
                } else {
                    listO = uh.a.O(new mm.f(next.getKey(), next.getValue()));
                }
            }
        }
        Map mapY0 = nm.u.y0(nm.m.R0(listO, new k0.i(10)));
        for (String str2 : mapY0.keySet()) {
            gi.k.l(str2, "key");
            List listD0 = dn.n.D0(str2, new String[]{"#"});
            ComponentName componentNameUnflattenFromString = ComponentName.unflattenFromString((String) listD0.get(0));
            try {
                i6 = Integer.parseInt((String) listD0.get(1));
            } catch (Exception unused) {
                i6 = 0;
            }
            ComponentKey componentKey = componentNameUnflattenFromString != null ? new ComponentKey(componentNameUnflattenFromString, UserHandleWrapper.INSTANCE.getUserHandle(i6)) : null;
            if (componentKey != null) {
                Object obj = mapY0.get(str2);
                gi.k.k(obj, "null cannot be cast to non-null type kotlin.Long");
                arrayList.add(new mm.f(componentKey, (Long) obj));
            }
        }
        return arrayList;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    public final Object d(ComponentKey componentKey, Continuation continuation) {
        i iVar;
        Mutex mutex;
        if (continuation instanceof i) {
            iVar = (i) continuation;
            int i6 = iVar.f10567l;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                iVar.f10567l = i6 - Integer.MIN_VALUE;
            } else {
                iVar = new i(this, continuation);
            }
        } else {
            iVar = new i(this, continuation);
        }
        Object obj = iVar.f10565j;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = iVar.f10567l;
        if (i10 == 0) {
            uh.a.l0(obj);
            iVar.f10562e = this;
            iVar.f10563h = componentKey;
            mutex = this.f10578e;
            iVar.f10564i = mutex;
            iVar.f10567l = 1;
            if (mutex.lock(null, iVar) == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i10 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            Mutex mutex2 = iVar.f10564i;
            componentKey = iVar.f10563h;
            j jVar = iVar.f10562e;
            uh.a.l0(obj);
            mutex = mutex2;
            this = jVar;
        }
        try {
            this.f10579f.removeIf(new u4.o0(19, new androidx.compose.ui.platform.e(22, componentKey)));
            return mm.n.f17980a;
        } finally {
            mutex.unlock(null);
        }
    }
}
