package aj;

import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.HoneySystemSource;
import com.honeyspace.sdk.source.BadgeDataSource;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.ComponentKey;
import com.honeyspace.ui.common.model.AppItemCreator;
import com.honeyspace.ui.common.model.IconItemDataCreator;
import com.samsung.app.honeyspace.edge.appsedge.data.entity.ItemFactory;
import com.samsung.app.honeyspace.edge.appsedge.data.entity.item.ComponentItem;
import com.samsung.app.honeyspace.edge.appsedge.data.entity.item.Item;
import com.samsung.app.honeyspace.edge.appsedge.data.entity.item.PairItem;
import java.util.ArrayList;
import javax.inject.Inject;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineDispatcher;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.flow.Flow;
import ti.w;

/* JADX INFO: loaded from: classes2.dex */
public final class n implements db.a, LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final IconItemDataCreator f501e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final AppItemCreator f502h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final w f503i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final ui.b f504j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final ItemFactory f505k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final CoroutineDispatcher f506l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final String f507m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final Flow f508n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final Flow f509o;

    @Inject
    public n(HoneySystemSource honeySystemSource, IconItemDataCreator iconItemDataCreator, AppItemCreator appItemCreator, BadgeDataSource badgeDataSource, w wVar, ui.b bVar, ItemFactory itemFactory, CoroutineDispatcher coroutineDispatcher) {
        gi.k.m(honeySystemSource, "honeySystemSource");
        gi.k.m(iconItemDataCreator, "appIconDataCreator");
        gi.k.m(appItemCreator, "appItemCreator");
        gi.k.m(badgeDataSource, "badgeDataSource");
        gi.k.m(wVar, "dbHelper");
        gi.k.m(bVar, "itemDao");
        gi.k.m(itemFactory, "itemFactory");
        gi.k.m(coroutineDispatcher, "ioDispatcher");
        this.f501e = iconItemDataCreator;
        this.f502h = appItemCreator;
        this.f503i = wVar;
        this.f504j = bVar;
        this.f505k = itemFactory;
        this.f506l = coroutineDispatcher;
        this.f507m = "AppsEdge.FolderRepository";
        this.f508n = honeySystemSource.getPackageSource().getPackageUpdateEvent();
        this.f509o = badgeDataSource.getCounter();
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0016  */
    public static final Object h(n nVar, Item item, Continuation continuation) {
        i iVar;
        nVar.getClass();
        if (continuation instanceof i) {
            iVar = (i) continuation;
            int i6 = iVar.f483j;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                iVar.f483j = i6 - Integer.MIN_VALUE;
            } else {
                iVar = new i(nVar, continuation);
            }
        } else {
            iVar = new i(nVar, continuation);
        }
        i iVar2 = iVar;
        Object objCreate = iVar2.f481h;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = iVar2.f483j;
        if (i10 == 0) {
            uh.a.l0(objCreate);
            if (item instanceof PairItem) {
                String str = item.getData().f24132j;
                if (str != null) {
                    return new cb.l(nVar.f501e.createPairItem(item.getData().f24123a, str), item.getData().f24126d, true);
                }
            } else if (item instanceof ComponentItem) {
                AppItemCreator appItemCreator = nVar.f502h;
                int i11 = item.getData().f24123a;
                ComponentKey componentKey = item.getComponentKey();
                iVar2.f480e = item;
                iVar2.f483j = 1;
                objCreate = appItemCreator.create(i11, null, componentKey, (24 & 8) != 0 ? false : false, (24 & 16) != 0 ? false : false, iVar2);
                if (objCreate == coroutine_suspended) {
                    return coroutine_suspended;
                }
            }
            return null;
        }
        if (i10 != 1) {
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        item = iVar2.f480e;
        uh.a.l0(objCreate);
        return new cb.j(item.getData().f24126d, (AppItem) objCreate, true);
    }

    @Override // db.a
    public final void a(int i6, ArrayList arrayList) {
        LogTagBuildersKt.info(this, "update : id=" + i6 + " size=" + arrayList.size());
        BuildersKt__Builders_commonKt.launch$default(CoroutineScopeKt.CoroutineScope(this.f506l), null, null, new k(this, i6, arrayList, null), 3, null);
    }

    @Override // db.a
    public final void b(cb.n nVar, int i6) {
        gi.k.m(nVar, ParserConstants.TAG_ITEM);
        LogTagBuildersKt.info(this, "update : id=" + i6 + " item=" + nVar);
        BuildersKt__Builders_commonKt.launch$default(CoroutineScopeKt.CoroutineScope(this.f506l), null, null, new j(this, nVar, i6, null), 3, null);
    }

    @Override // db.a
    public final void c(cb.n nVar, String str) {
        gi.k.m(nVar, ParserConstants.TAG_ITEM);
        LogTagBuildersKt.info(this, "delete : item=" + nVar);
        BuildersKt__Builders_commonKt.launch$default(CoroutineScopeKt.CoroutineScope(this.f506l), null, null, new a(this, nVar, null), 3, null);
    }

    @Override // db.a
    public final void d(int i6, String str) {
        gi.k.m(str, "title");
        LogTagBuildersKt.info(this, "updateTitle : id=" + i6 + " title=" + str);
        BuildersKt__Builders_commonKt.launch$default(CoroutineScopeKt.CoroutineScope(this.f506l), null, null, new m(this, i6, str, null), 3, null);
    }

    @Override // db.a
    public final int e() {
        return -1;
    }

    @Override // db.a
    public final void f(int i6, int i10, int i11) {
        StringBuilder sbS = android.support.v4.media.e.s("updateColor : id=", i6, " color=", i10, " options=");
        sbS.append(i11);
        LogTagBuildersKt.info(this, sbS.toString());
        BuildersKt__Builders_commonKt.launch$default(CoroutineScopeKt.CoroutineScope(this.f506l), null, null, new l(this, i6, i10, i11, null), 3, null);
    }

    @Override // db.a
    public final void g(cb.n nVar, int i6) {
        gi.k.m(nVar, ParserConstants.TAG_ITEM);
        LogTagBuildersKt.info(this, "insert : id=" + i6 + " item=" + nVar);
    }

    @Override // db.a
    public final Flow get(int i6) {
        throw new mm.e("An operation is not implemented: Not yet implemented");
    }

    @Override // db.a
    public final Flow getPackageUpdateEvent() {
        return this.f508n;
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f507m;
    }
}
