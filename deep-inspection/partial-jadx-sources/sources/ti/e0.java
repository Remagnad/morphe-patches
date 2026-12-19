package ti;

import android.content.ComponentName;
import android.content.Context;
import android.content.pm.PackageManager;
import android.os.UserHandle;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.MultiWindowUtils;
import com.honeyspace.sdk.ComponentConstants;
import com.honeyspace.sdk.source.entity.PairAppsItem;
import com.samsung.android.app.SemRoleManager;
import com.samsung.app.honeyspace.edge.appsedge.data.entity.ItemFactory;
import com.samsung.app.honeyspace.edge.appsedge.data.entity.item.Item;
import dagger.hilt.android.qualifiers.ApplicationContext;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import javax.inject.Inject;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;

/* JADX INFO: loaded from: classes2.dex */
public final class e0 implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f23108e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final ItemFactory f23109h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final pi.k f23110i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final String f23111j;

    @Inject
    public e0(@ApplicationContext Context context, ItemFactory itemFactory, pi.k kVar) {
        gi.k.m(context, "context");
        gi.k.m(itemFactory, "itemFactory");
        gi.k.m(kVar, "settingUtils");
        this.f23108e = context;
        this.f23109h = itemFactory;
        this.f23110i = kVar;
        this.f23111j = "AppsEdge.Preset";
    }

    /* JADX WARN: Code duplicated, block: B:75:0x01ad  */
    /* JADX WARN: Code duplicated, block: B:7:0x0019  */
    public final Object a(w wVar, Continuation continuation) {
        d0 d0Var;
        List list;
        mm.n nVar;
        ArrayList arrayList;
        Object obj;
        mm.n nVar2;
        Iterator it;
        int i6;
        String strFlattenToString;
        String string;
        String strFlattenToShortString;
        String strFlattenToShortString2;
        String strFlattenToShortString3;
        e0 e0Var = this;
        w wVar2 = wVar;
        if (continuation instanceof d0) {
            d0Var = (d0) continuation;
            int i10 = d0Var.f23104k;
            if ((i10 & Integer.MIN_VALUE) != 0) {
                d0Var.f23104k = i10 - Integer.MIN_VALUE;
            } else {
                d0Var = new d0(e0Var, continuation);
            }
        } else {
            d0Var = new d0(e0Var, continuation);
        }
        Object obj2 = d0Var.f23102i;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i11 = d0Var.f23104k;
        mm.n nVar3 = mm.n.f17980a;
        int i12 = 0;
        int i13 = 1;
        if (i11 == 0) {
            uh.a.l0(obj2);
            ArrayList arrayList2 = new ArrayList();
            String component = ComponentConstants.INSTANCE.getComponent(ComponentConstants.SAMSUNG_MESSAGE_PACKAGE);
            boolean z2 = pi.g.f20386a;
            pi.k kVar = e0Var.f23110i;
            if (z2) {
                if (MultiWindowUtils.INSTANCE.isSupportMultiSplit() && kVar.e()) {
                    list = g0.f23130f;
                } else {
                    list = ki.c.f16551a ? g0.f23128d : g0.f23129e;
                }
            } else if (MultiWindowUtils.INSTANCE.isSupportMultiSplit() && kVar.e()) {
                list = g0.f23127c;
            } else {
                list = ki.c.f16551a ? g0.f23126b : g0.f23125a;
            }
            LogTagBuildersKt.info(e0Var, "addDefaultItems: " + list);
            Iterator it2 = list.iterator();
            while (it2.hasNext()) {
                List listD0 = dn.n.D0((String) it2.next(), new String[]{","});
                int i14 = Integer.parseInt((String) listD0.get(i12));
                ItemFactory itemFactory = e0Var.f23109h;
                Context context = e0Var.f23108e;
                if (i14 != 0) {
                    if (i14 != 4) {
                        obj = coroutine_suspended;
                        nVar2 = nVar3;
                        it = it2;
                    } else {
                        String str = (String) listD0.get(i13);
                        StringBuilder sb2 = new StringBuilder();
                        List listD1 = dn.n.D0(str, new String[]{";"});
                        if (listD1.isEmpty() || !(listD1.size() == 2 || listD1.size() == 3)) {
                            obj = coroutine_suspended;
                            nVar2 = nVar3;
                            it = it2;
                            string = null;
                        } else {
                            PackageManager packageManager = context.getPackageManager();
                            gi.k.l(packageManager, "context.packageManager");
                            ComponentName componentNameZ = tm.a.z(packageManager, (String) listD1.get(0));
                            if (componentNameZ == null || (strFlattenToShortString = componentNameZ.flattenToShortString()) == null) {
                                obj = coroutine_suspended;
                                nVar2 = nVar3;
                                it = it2;
                            } else {
                                PackageManager packageManager2 = context.getPackageManager();
                                gi.k.l(packageManager2, "context.packageManager");
                                it = it2;
                                ComponentName componentNameZ2 = tm.a.z(packageManager2, (String) listD1.get(1));
                                if (componentNameZ2 == null || (strFlattenToShortString2 = componentNameZ2.flattenToShortString()) == null) {
                                    obj = coroutine_suspended;
                                    nVar2 = nVar3;
                                } else {
                                    int i15 = MultiWindowUtils.INSTANCE.isSupportMultiSplit() ? 2 : 3;
                                    nVar2 = nVar3;
                                    int iSemGetMyUserId = UserHandle.semGetMyUserId();
                                    obj = coroutine_suspended;
                                    sb2.append(listD1.size());
                                    sb2.append(";");
                                    sb2.append(i15);
                                    sb2.append(";0.5;0.5;");
                                    com.honeyspace.ui.common.parser.a.x(sb2, strFlattenToShortString, PairAppsItem.DELIMITER_USER_ID, iSemGetMyUserId, ";");
                                    sb2.append(strFlattenToShortString2);
                                    sb2.append(PairAppsItem.DELIMITER_USER_ID);
                                    sb2.append(iSemGetMyUserId);
                                    if (listD1.size() == 3) {
                                        PackageManager packageManager3 = context.getPackageManager();
                                        gi.k.l(packageManager3, "context.packageManager");
                                        ComponentName componentNameZ3 = tm.a.z(packageManager3, (String) listD1.get(2));
                                        if (componentNameZ3 != null && (strFlattenToShortString3 = componentNameZ3.flattenToShortString()) != null) {
                                            sb2.append(";");
                                            sb2.append(strFlattenToShortString3);
                                            sb2.append(PairAppsItem.DELIMITER_USER_ID);
                                            sb2.append(iSemGetMyUserId);
                                        }
                                    }
                                    string = sb2.toString();
                                }
                            }
                            string = null;
                        }
                        String str2 = string;
                        if (str2 != null) {
                            Boxing.boxBoolean(arrayList2.add(itemFactory.getItem(new ui.i(0, i14, 0, (String) null, 0, (String) null, 0, 0, str2, 507))));
                        }
                    }
                    i12 = 0;
                } else {
                    obj = coroutine_suspended;
                    nVar2 = nVar3;
                    it = it2;
                    String str3 = (String) listD0.get(i13);
                    if (gi.k.d(component, str3)) {
                        List roleHolders = new SemRoleManager(context).getRoleHolders("android.app.role.SMS");
                        gi.k.k(roleHolders, "null cannot be cast to non-null type kotlin.collections.List<kotlin.String>");
                        if (roleHolders.isEmpty()) {
                            str3 = null;
                            i6 = 0;
                        } else {
                            i6 = 0;
                            str3 = (String) roleHolders.get(0);
                        }
                        if (str3 == null) {
                            str3 = component;
                        }
                    } else {
                        i6 = 0;
                    }
                    PackageManager packageManager4 = context.getPackageManager();
                    gi.k.l(packageManager4, "context.packageManager");
                    ComponentName componentNameZ4 = tm.a.z(packageManager4, str3);
                    if (componentNameZ4 != null && (strFlattenToString = componentNameZ4.flattenToString()) != null) {
                        Boxing.boxBoolean(arrayList2.add(itemFactory.getItem(new ui.i(0, i14, 0, strFlattenToString, UserHandle.semGetMyUserId(), (String) null, 0, 0, (String) null, 971))));
                    }
                    i12 = i6;
                }
                i13 = 1;
                e0Var = this;
                it2 = it;
                nVar3 = nVar2;
                coroutine_suspended = obj;
            }
            Object obj3 = coroutine_suspended;
            nVar = nVar3;
            if (!(!arrayList2.isEmpty())) {
                return nVar;
            }
            d0Var.f23100e = wVar2;
            d0Var.f23101h = arrayList2;
            d0Var.f23104k = 1;
            coroutine_suspended = obj3;
            if (wVar2.g(d0Var) == coroutine_suspended) {
                return coroutine_suspended;
            }
            arrayList = arrayList2;
        } else {
            if (i11 != 1) {
                if (i11 != 2) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                uh.a.l0(obj2);
                return nVar3;
            }
            arrayList = d0Var.f23101h;
            wVar2 = d0Var.f23100e;
            uh.a.l0(obj2);
            nVar = nVar3;
        }
        Iterator it3 = arrayList.iterator();
        while (it3.hasNext()) {
            ((Item) it3.next()).getData().d(i12);
            i12++;
        }
        ArrayList arrayList3 = new ArrayList(cn.n.u0(arrayList, 10));
        Iterator it4 = arrayList.iterator();
        while (it4.hasNext()) {
            arrayList3.add(((Item) it4.next()).getData());
        }
        d0Var.f23100e = null;
        d0Var.f23101h = null;
        d0Var.f23104k = 2;
        return wVar2.o(arrayList3, d0Var) == coroutine_suspended ? coroutine_suspended : nVar;
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f23111j;
    }
}
