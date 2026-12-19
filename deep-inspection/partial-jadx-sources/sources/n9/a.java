package n9;

import android.content.Context;
import android.content.Intent;
import android.os.Bundle;
import android.util.Log;
import c9.d0;
import c9.i0;
import c9.v0;
import c9.w0;
import com.honeyspace.search.provider.ContentSearchProvider;
import com.sec.android.app.launcher.R;
import gi.k;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.concurrent.CountDownLatch;
import kotlin.coroutines.Continuation;
import kotlin.jvm.internal.z;
import kotlinx.coroutines.flow.FlowCollector;
import mm.n;

/* JADX INFO: loaded from: classes.dex */
public final class a implements FlowCollector {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ ContentSearchProvider f18108e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ String f18109h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ CountDownLatch f18110i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ z f18111j;

    public a(ContentSearchProvider contentSearchProvider, String str, CountDownLatch countDownLatch, z zVar) {
        this.f18108e = contentSearchProvider;
        this.f18109h = str;
        this.f18110i = countDownLatch;
        this.f18111j = zVar;
    }

    /* JADX WARN: Code duplicated, block: B:23:0x005c  */
    /* JADX WARN: Code duplicated, block: B:46:0x00bf  */
    /* JADX WARN: Code duplicated, block: B:56:0x0069 A[SYNTHETIC] */
    @Override // kotlinx.coroutines.flow.FlowCollector
    public final Object emit(Object obj, Continuation continuation) {
        Object next;
        i0 i0Var;
        i0 i0Var2;
        String string;
        Iterator it;
        Object next2;
        w0 w0Var = (w0) obj;
        boolean z2 = w0Var instanceof v0;
        ContentSearchProvider contentSearchProvider = this.f18108e;
        if (z2 || w0Var.f4272e.isEmpty()) {
            Log.i(contentSearchProvider.f6314e, "invalid result");
        } else {
            Context context = contentSearchProvider.getContext();
            k.j(context);
            ArrayList arrayList = w0Var.f4272e;
            String str = this.f18109h;
            k.m(str, "cpName");
            k.m(arrayList, "contents");
            int iHashCode = str.hashCode();
            if (iHashCode != -1998723398) {
                if (iHashCode != 103780019) {
                    it = arrayList.iterator();
                    do {
                        if (it.hasNext()) {
                            next2 = null;
                            break;
                        }
                        next2 = it.next();
                    } while (!(!(((i0) next2) instanceof d0)));
                    i0Var = (i0) next2;
                } else {
                    it = arrayList.iterator();
                    do {
                        if (it.hasNext()) {
                            next2 = null;
                            break;
                        }
                        next2 = it.next();
                    } while (!(!(((i0) next2) instanceof d0)));
                    i0Var = (i0) next2;
                }
            } else if (str.equals("spotify")) {
                Iterator it2 = arrayList.iterator();
                do {
                    if (!it2.hasNext()) {
                        next = null;
                        break;
                    }
                    next = it2.next();
                    i0Var2 = (i0) next;
                    string = context.getResources().getString(R.string.search_category_songs);
                    k.l(string, "context.resources.getStr…ng.search_category_songs)");
                } while (!((i0Var2 instanceof d0) && k.d(i0Var2.d(), string)));
                int iIndexOf = arrayList.indexOf(next) + 1;
                if (iIndexOf < arrayList.size()) {
                    i0Var = (i0) arrayList.get(iIndexOf);
                } else {
                    i0Var = null;
                }
            } else {
                i0Var = null;
            }
            if (i0Var != null) {
                Intent intent = i0Var.f4212i;
                String uri = intent != null ? intent.toUri(1) : null;
                Log.i("ContentSearchProvider", "view intent : " + uri + "}");
                z zVar = this.f18111j;
                ((Bundle) zVar.f16619e).putString("title", i0Var.d());
                ((Bundle) zVar.f16619e).putString("intent", uri);
            }
            Log.i(contentSearchProvider.f6314e, "returned valid result");
        }
        this.f18110i.countDown();
        return n.f17980a;
    }
}
