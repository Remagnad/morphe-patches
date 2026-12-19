package md;

import android.content.Context;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.sdk.HoneySystemSource;
import com.honeyspace.sdk.source.entity.ComponentKey;
import dagger.hilt.EntryPoints;
import java.util.Set;
import kotlin.coroutines.Continuation;

/* JADX INFO: loaded from: classes2.dex */
public abstract class l implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f17798e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final v f17799h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f17800i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final HoneySystemSource f17801j;

    public l(Context context, v vVar) {
        gi.k.m(context, "context");
        gi.k.m(vVar, "itemMaker");
        this.f17798e = context;
        this.f17799h = vVar;
        Object obj = EntryPoints.get(context, a.class);
        gi.k.l(obj, "get(context, HoneySystem…ceEntryPoint::class.java)");
        this.f17801j = ((gl.t) ((a) obj)).getHoneySystemSource();
    }

    public static boolean c(ComponentKey componentKey, Set set, Set set2) {
        gi.k.m(componentKey, "key");
        gi.k.m(set, "filteringItems");
        gi.k.m(set2, "filteringPackages");
        return !set2.isEmpty() ? set.contains(componentKey) || set2.contains(componentKey.getComponentName().getPackageName()) : set.contains(componentKey);
    }

    public abstract Object a(Set set, Set set2, Set set3, Continuation continuation);

    public void b(int i6) {
        this.f17800i = i6;
    }

    public Object d(Continuation continuation) {
        return mm.n.f17980a;
    }
}
