package f9;

import android.content.Context;
import android.content.SharedPreferences;
import com.google.gson.reflect.TypeToken;
import dagger.hilt.android.qualifiers.ApplicationContext;
import java.io.StringReader;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import javax.inject.Inject;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlinx.coroutines.flow.MutableSharedFlow;
import kotlinx.coroutines.flow.SharedFlowKt;
import kotlinx.coroutines.sync.Mutex;
import kotlinx.coroutines.sync.MutexKt;

/* JADX INFO: loaded from: classes.dex */
public final class y {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f10777a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final String f10778b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f10779c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final int f10780d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Mutex f10781e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final mm.j f10782f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final MutableSharedFlow f10783g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f10784h;

    @Inject
    public y(@ApplicationContext Context context) {
        gi.k.m(context, "context");
        this.f10777a = context;
        this.f10778b = "pref_search_history";
        this.f10779c = 20;
        this.f10780d = 5;
        this.f10781e = MutexKt.Mutex$default(false, 1, null);
        this.f10782f = gi.k.G(new g1.y(26, this));
        this.f10783g = SharedFlowKt.MutableSharedFlow$default(0, 0, null, 7, null);
    }

    public static final List a(y yVar) {
        Context context = yVar.f10777a;
        String str = yVar.f10778b;
        List arrayList = null;
        String string = context.getSharedPreferences(str, 0).getString(str, null);
        if (string != null) {
            arrayList = (List) new com.google.gson.j().b(new StringReader(string), TypeToken.get(new TypeToken<List<String>>() { // from class: com.honeyspace.search.datamodel.datasources.HistoryDataManager$loadFromPersist$historyList$1$1$1
            }.getType()));
        }
        if (arrayList == null) {
            arrayList = new ArrayList();
        }
        List listSynchronizedList = Collections.synchronizedList(arrayList);
        gi.k.l(listSynchronizedList, "synchronizedList(historyList)");
        return listSynchronizedList;
    }

    public static final void b(y yVar) {
        String strG = new com.google.gson.j().g(yVar.d());
        Context context = yVar.f10777a;
        String str = yVar.f10778b;
        SharedPreferences.Editor editorEdit = context.getSharedPreferences(str, 0).edit();
        editorEdit.putString(str, strG);
        editorEdit.apply();
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    public final Object c(Continuation continuation) {
        u uVar;
        Mutex mutex;
        if (continuation instanceof u) {
            uVar = (u) continuation;
            int i6 = uVar.f10723k;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                uVar.f10723k = i6 - Integer.MIN_VALUE;
            } else {
                uVar = new u(this, continuation);
            }
        } else {
            uVar = new u(this, continuation);
        }
        Object obj = uVar.f10721i;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = uVar.f10723k;
        if (i10 == 0) {
            uh.a.l0(obj);
            uVar.f10719e = this;
            mutex = this.f10781e;
            uVar.f10720h = mutex;
            uVar.f10723k = 1;
            if (mutex.lock(null, uVar) == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i10 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            Mutex mutex2 = uVar.f10720h;
            y yVar = uVar.f10719e;
            uh.a.l0(obj);
            mutex = mutex2;
            this = yVar;
        }
        try {
            return nm.m.W0(this.d().subList(0, Integer.min(this.f10780d, this.d().size())));
        } finally {
            mutex.unlock(null);
        }
    }

    public final List d() {
        return (List) this.f10782f.getValue();
    }
}
