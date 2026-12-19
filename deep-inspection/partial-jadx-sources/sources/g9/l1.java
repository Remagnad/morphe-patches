package g9;

import android.content.ComponentName;
import android.content.ContentResolver;
import com.honeyspace.sdk.HoneySystemSource;
import com.honeyspace.sdk.database.HoneyDataSource;
import com.honeyspace.sdk.database.entity.ItemData;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;

/* JADX INFO: loaded from: classes.dex */
public final class l1 extends f0 {

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final ContentResolver f11854k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final HoneySystemSource f11855l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final f9.t0 f11856m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final HoneyDataSource f11857n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final f9.f f11858o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final f9.r1 f11859p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final String f11860q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public int f11861r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final long f11862s;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public l1(String str, ContentResolver contentResolver, HoneySystemSource honeySystemSource, f9.t0 t0Var, HoneyDataSource honeyDataSource, f9.f fVar, f9.r1 r1Var) {
        super("AppTask", str);
        gi.k.m(str, "keyword");
        gi.k.m(honeySystemSource, "honeySystemSource");
        gi.k.m(t0Var, "preferenceManager");
        gi.k.m(honeyDataSource, "honeyDataSource");
        gi.k.m(fVar, "appGridManager");
        gi.k.m(r1Var, "searchedApplicationManager");
        this.f11854k = contentResolver;
        this.f11855l = honeySystemSource;
        this.f11856m = t0Var;
        this.f11857n = honeyDataSource;
        this.f11858o = fVar;
        this.f11859p = r1Var;
        this.f11860q = "SearchEngineApplication";
        this.f11862s = 100L;
    }

    @Override // g9.f0
    public final Object d(v vVar) {
        BuildersKt__Builders_commonKt.launch$default(vVar.f12008c, null, null, new g1(this, null), 3, null);
        BuildersKt__Builders_commonKt.launch$default(vVar.f12008c, null, null, new i1(this, null), 3, null);
        BuildersKt__Builders_commonKt.launch$default(vVar.f12008c, null, null, new j1(this, null), 3, null);
        return this.f11735j;
    }

    @Override // g9.f0
    public final List e() {
        return uh.a.O("AppTask");
    }

    /* JADX WARN: Code duplicated, block: B:56:0x0152  */
    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    @Override // g9.f0
    public final Object g(v vVar, Continuation continuation) {
        k1 k1Var;
        c9.w0 w0Var;
        Object objA;
        Object obj;
        l1 l1Var;
        kotlin.jvm.internal.z zVar;
        c9.w0 w0Var2;
        boolean z2;
        boolean z3;
        if (continuation instanceof k1) {
            k1Var = (k1) continuation;
            int i6 = k1Var.f11817n;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                k1Var.f11817n = i6 - Integer.MIN_VALUE;
            } else {
                k1Var = new k1(this, continuation);
            }
        } else {
            k1Var = new k1(this, continuation);
        }
        Object obj2 = k1Var.f11815l;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = k1Var.f11817n;
        if (i10 == 0) {
            uh.a.l0(obj2);
            w0Var = new c9.w0("AppTask", this.f11733h);
            kotlin.jvm.internal.z zVar2 = new kotlin.jvm.internal.z();
            zVar2.f16619e = nm.o.f18313e;
            boolean z9 = this.f11856m.f10712a.getSharedPreferences("pref_default", 0).getBoolean("show_hidden_apps", false);
            long size = this.f11862s;
            if (!z9) {
                List<ItemData> hiddenAppList = this.f11857n.getHiddenAppList();
                ArrayList arrayList = new ArrayList();
                for (Object obj3 : hiddenAppList) {
                    int i11 = d1.f11710a[((ItemData) obj3).getHidden().ordinal()];
                    if (i11 == 1 || i11 == 2) {
                        arrayList.add(obj3);
                    }
                }
                zVar2.f16619e = arrayList;
                size += (long) arrayList.size();
            }
            String str = this.f11733h;
            k1Var.f11810e = this;
            k1Var.f11811h = vVar;
            k1Var.f11812i = w0Var;
            k1Var.f11813j = w0Var;
            k1Var.f11814k = zVar2;
            k1Var.f11817n = 1;
            if (((Boolean) vVar.f12015j.getValue()).booleanValue()) {
                Object value = vVar.f12012g.getValue();
                gi.k.l(value, "<get-locale>(...)");
                objA = new f9.m(this.f11854k, (Locale) value, vVar.f12007b).a(str, size, true);
            } else {
                objA = new f9.l(this.f11855l).a(str, size, k1Var);
            }
            if (objA == coroutine_suspended) {
                return coroutine_suspended;
            }
            obj = objA;
            l1Var = this;
            zVar = zVar2;
            w0Var2 = w0Var;
        } else {
            if (i10 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            zVar = k1Var.f11814k;
            c9.w0 w0Var3 = k1Var.f11813j;
            c9.w0 w0Var4 = k1Var.f11812i;
            v vVar2 = k1Var.f11811h;
            l1Var = k1Var.f11810e;
            uh.a.l0(obj2);
            w0Var = w0Var3;
            vVar = vVar2;
            w0Var2 = w0Var4;
            obj = obj2;
        }
        ArrayList arrayList2 = new ArrayList();
        for (Object obj4 : (List) obj) {
            c9.b bVar = (c9.b) obj4;
            List list = (List) zVar.f16619e;
            l1Var.getClass();
            if (!(list instanceof Collection) || !list.isEmpty()) {
                Iterator it = list.iterator();
                while (true) {
                    if (!it.hasNext()) {
                        z3 = false;
                        break;
                    }
                    ItemData itemData = (ItemData) it.next();
                    String component = itemData.getComponent();
                    if (component == null || itemData.getProfileId() != bVar.f4178o) {
                        z2 = false;
                    } else {
                        ComponentName componentNameUnflattenFromString = ComponentName.unflattenFromString(component);
                        if (componentNameUnflattenFromString != null ? componentNameUnflattenFromString.equals(ComponentName.createRelative(bVar.f4176m, bVar.f4177n)) : false) {
                            z2 = true;
                        } else {
                            z2 = false;
                        }
                    }
                    if (z2) {
                        z3 = true;
                        break;
                    }
                }
            } else {
                z3 = false;
                break;
            }
            if (!z3) {
                arrayList2.add(obj4);
            }
        }
        ArrayList arrayList3 = new ArrayList();
        for (Object obj5 : arrayList2) {
            c9.b bVar2 = (c9.b) obj5;
            if (l1Var.c(vVar, new ComponentName(bVar2.f4176m, bVar2.f4177n), bVar2.f4178o)) {
                arrayList3.add(obj5);
            }
        }
        w0Var.f4272e.addAll(arrayList3);
        w0Var.o(l1Var.f11733h);
        List listO = uh.a.O(w0Var2);
        String str2 = l1Var.f11733h;
        f9.r1 r1Var = l1Var.f11859p;
        r1Var.getClass();
        gi.k.m(str2, "keyword");
        r1Var.f10696a.setValue(new mm.f(str2, listO));
        return listO;
    }
}
