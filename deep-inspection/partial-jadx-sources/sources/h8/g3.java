package h8;

import android.content.Context;
import com.honeyspace.common.di.HoneySpaceInfo;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.Honey;
import com.honeyspace.sdk.HoneyData;
import com.honeyspace.sdk.HoneyFactory;
import com.honeyspace.sdk.HoneyInfo;
import com.honeyspace.sdk.HoneyPlugin;
import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.sdk.HoneySpace;
import com.honeyspace.sdk.HoneySpaceManager;
import com.honeyspace.sdk.database.HoneyDataSource;
import com.honeyspace.sdk.database.HoneySpaceDataSource;
import com.honeyspace.sdk.database.entity.ItemGroupData;
import com.honeyspace.sdk.database.entity.SpaceData;
import com.honeyspace.sdk.database.field.DisplayType;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import javax.inject.Inject;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.CoroutineDispatcher;

/* JADX INFO: loaded from: classes.dex */
public final class g3 implements HoneySpaceManager, LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final HoneySpaceInfo f12835e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final CoroutineDispatcher f12836h;

    @Inject
    public HoneyDataSource honeyDataSource;

    @Inject
    public HoneyFactory honeyFactory;

    @Inject
    public HoneySharedData honeySharedData;

    @Inject
    public HoneySpaceDataSource honeySpaceDataSource;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final String f12837i;

    @Inject
    public com.honeyspace.core.repository.s1 pluginManager;

    @Inject
    public g3(HoneySpaceInfo honeySpaceInfo, CoroutineDispatcher coroutineDispatcher) {
        gi.k.m(honeySpaceInfo, "spaceInfo");
        gi.k.m(coroutineDispatcher, "ioDispatcher");
        this.f12835e = honeySpaceInfo;
        this.f12836h = coroutineDispatcher;
        this.f12837i = "HoneySpaceManagerImpl";
    }

    @Override // com.honeyspace.sdk.HoneySpaceManager
    public final Honey createAloneHoney(Context context, ItemGroupData itemGroupData) {
        gi.k.m(context, "context");
        gi.k.m(itemGroupData, "data");
        HoneyFactory honeyFactory = this.honeyFactory;
        if (honeyFactory != null) {
            return honeyFactory.createAlone(new HoneyInfo(null, itemGroupData.getRefPackageName(), itemGroupData.getType(), 1, null), new HoneyData(itemGroupData.getId(), null, null, null, 14, null), context);
        }
        gi.k.Z("honeyFactory");
        throw null;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    @Override // com.honeyspace.sdk.HoneySpaceManager
    public final Object createHoneyList(Context context, String str, DisplayType displayType, Continuation continuation) {
        a3 a3Var;
        if (continuation instanceof a3) {
            a3Var = (a3) continuation;
            int i6 = a3Var.f12808k;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                a3Var.f12808k = i6 - Integer.MIN_VALUE;
            } else {
                a3Var = new a3(this, continuation);
            }
        } else {
            a3Var = new a3(this, continuation);
        }
        Object objWithContext = a3Var.f12806i;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = a3Var.f12808k;
        if (i10 == 0) {
            uh.a.l0(objWithContext);
            LogTagBuildersKt.info(this, "getHoneyList() honeyType=" + str + " " + displayType);
            b3 b3Var = new b3(this, str, displayType, null);
            a3Var.f12804e = this;
            a3Var.f12805h = context;
            a3Var.f12808k = 1;
            objWithContext = BuildersKt.withContext(this.f12836h, b3Var, a3Var);
            if (objWithContext == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i10 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            context = a3Var.f12805h;
            this = a3Var.f12804e;
            uh.a.l0(objWithContext);
        }
        List list = (List) objWithContext;
        LogTagBuildersKt.info(this, "getHoneyList() ItemGroupData=" + list);
        ArrayList arrayList = new ArrayList(cn.n.u0(list, 10));
        Iterator it = list.iterator();
        while (it.hasNext()) {
            arrayList.add(this.createAloneHoney(context, (ItemGroupData) it.next()));
        }
        return arrayList;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    @Override // com.honeyspace.sdk.HoneySpaceManager
    public final Object createSpace(Continuation continuation) {
        c3 c3Var;
        kotlin.jvm.internal.z zVar;
        Object objWithContext;
        HoneySpace honeySpaceCreateSpace;
        if (continuation instanceof c3) {
            c3Var = (c3) continuation;
            int i6 = c3Var.f12821k;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                c3Var.f12821k = i6 - Integer.MIN_VALUE;
            } else {
                c3Var = new c3(this, continuation);
            }
        } else {
            c3Var = new c3(this, continuation);
        }
        Object obj = c3Var.f12819i;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = c3Var.f12821k;
        HoneySpace honeySpace = null;
        if (i10 == 0) {
            uh.a.l0(obj);
            zVar = new kotlin.jvm.internal.z();
            d3 d3Var = new d3(this, null);
            c3Var.f12817e = this;
            c3Var.f12818h = zVar;
            c3Var.f12821k = 1;
            objWithContext = BuildersKt.withContext(this.f12836h, d3Var, c3Var);
            if (objWithContext == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i10 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            kotlin.jvm.internal.z zVar2 = c3Var.f12818h;
            g3 g3Var = c3Var.f12817e;
            uh.a.l0(obj);
            zVar = zVar2;
            this = g3Var;
            objWithContext = obj;
        }
        SpaceData spaceData = (SpaceData) objWithContext;
        if (spaceData != null) {
            LogTagBuildersKt.info(this, "getCurrentSpace() packageName=" + spaceData.getPackageName() + ", key=" + spaceData.getUniqueKey());
            com.honeyspace.core.repository.s1 s1Var = this.pluginManager;
            if (s1Var == null) {
                gi.k.Z("pluginManager");
                throw null;
            }
            HoneyPlugin honeyPluginA = s1Var.a(spaceData.getPackageName());
            if (honeyPluginA != null && (honeySpaceCreateSpace = honeyPluginA.createSpace(spaceData.getUniqueKey())) != null) {
                honeySpaceCreateSpace.onCreate();
                honeySpace = honeySpaceCreateSpace;
            }
            zVar.f16619e = honeySpace;
        }
        Object obj2 = zVar.f16619e;
        if (obj2 != null) {
            return obj2;
        }
        throw new IllegalStateException("getCurrentSpace() return null".toString());
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    @Override // com.honeyspace.sdk.HoneySpaceManager
    public final Object getCurrentSpace(Continuation continuation) {
        e3 e3Var;
        if (continuation instanceof e3) {
            e3Var = (e3) continuation;
            int i6 = e3Var.f12829j;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                e3Var.f12829j = i6 - Integer.MIN_VALUE;
            } else {
                e3Var = new e3(this, continuation);
            }
        } else {
            e3Var = new e3(this, continuation);
        }
        Object objWithContext = e3Var.f12827h;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = e3Var.f12829j;
        if (i10 == 0) {
            uh.a.l0(objWithContext);
            f3 f3Var = new f3(this, null);
            e3Var.f12826e = this;
            e3Var.f12829j = 1;
            objWithContext = BuildersKt.withContext(this.f12836h, f3Var, e3Var);
            if (objWithContext == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i10 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            this = e3Var.f12826e;
            uh.a.l0(objWithContext);
        }
        SpaceData spaceData = (SpaceData) objWithContext;
        if (spaceData == null) {
            return null;
        }
        LogTagBuildersKt.info(this, "getCurrentSpace() packageName=" + spaceData.getPackageName() + ", key=" + spaceData.getUniqueKey());
        com.honeyspace.core.repository.s1 s1Var = this.pluginManager;
        if (s1Var == null) {
            gi.k.Z("pluginManager");
            throw null;
        }
        HoneyPlugin honeyPluginA = s1Var.a(spaceData.getPackageName());
        if (honeyPluginA != null) {
            return honeyPluginA.getCurrentSpace(spaceData.getUniqueKey());
        }
        return null;
    }

    @Override // com.honeyspace.sdk.HoneySpaceManager
    public final HoneySharedData getHoneySharedData() {
        HoneySharedData honeySharedData = this.honeySharedData;
        if (honeySharedData != null) {
            return honeySharedData;
        }
        gi.k.Z("honeySharedData");
        throw null;
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f12837i;
    }

    @Override // com.honeyspace.sdk.HoneySpaceManager
    public final void setHomeContext(Context context) {
        gi.k.m(context, "context");
        com.honeyspace.core.repository.s1 s1Var = this.pluginManager;
        if (s1Var == null) {
            gi.k.Z("pluginManager");
            throw null;
        }
        s1Var.f6125p = new WeakReference(context);
        Iterator it = s1Var.f6118i.entrySet().iterator();
        while (it.hasNext()) {
            ((HoneyPlugin) ((Map.Entry) it.next()).getValue()).setUiContext(context);
        }
        HoneyFactory honeyFactory = s1Var.f6119j;
        if (honeyFactory != null) {
            honeyFactory.clearCache();
        } else {
            gi.k.Z("honeyFactory");
            throw null;
        }
    }

    @Override // com.honeyspace.sdk.HoneySpaceManager
    public final void setHoneySharedData(HoneySharedData honeySharedData) {
        gi.k.m(honeySharedData, "<set-?>");
        this.honeySharedData = honeySharedData;
    }
}
