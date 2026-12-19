package nl;

import android.content.Context;
import android.content.res.Configuration;
import android.content.res.Resources;
import android.os.Bundle;
import android.os.IBinder;
import android.view.SurfaceControlViewHost;
import android.view.View;
import com.honeyspace.common.di.SingletonEntryPoint;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.ui.window.WindowBounds;
import com.honeyspace.common.utils.BnrUtils;
import com.honeyspace.common.utils.ContextExtensionKt;
import com.honeyspace.common.utils.HoneySpaceUtility;
import com.honeyspace.sdk.Honey;
import com.honeyspace.sdk.HoneySpace;
import com.honeyspace.sdk.HoneySpaceManager;
import com.honeyspace.sdk.source.DeviceStatusSource;
import com.samsung.android.app.SemMultiWindowManager;
import dagger.hilt.EntryPoints;
import dagger.hilt.android.qualifiers.ApplicationContext;
import h8.y2;
import javax.inject.Inject;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineDispatcher;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Dispatchers;

/* JADX INFO: loaded from: classes2.dex */
public final class m implements LogTag {

    @Inject
    public DeviceStatusSource deviceStatusSource;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f18275e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final CoroutineDispatcher f18276h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final CoroutineScope f18277i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final y2 f18278j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final String f18279k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public String f18280l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public IBinder f18281m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public int f18282n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public int f18283o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public int f18284p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public boolean f18285q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public Honey f18286r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public SurfaceControlViewHost f18287s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public c f18288t;

    @Inject
    public p viewFileUtils;

    @Inject
    public m(@ApplicationContext Context context, CoroutineDispatcher coroutineDispatcher, CoroutineScope coroutineScope, y2 y2Var) {
        gi.k.m(context, "appContext");
        gi.k.m(coroutineDispatcher, "mainDispatcher");
        gi.k.m(coroutineScope, "applicationScope");
        gi.k.m(y2Var, "honeySpaceManagerContainer");
        this.f18275e = context;
        this.f18276h = coroutineDispatcher;
        this.f18277i = coroutineScope;
        this.f18278j = y2Var;
        this.f18279k = "HoneyHomePreview";
        this.f18282n = -1;
        this.f18283o = -1;
        this.f18284p = -1;
    }

    public static final boolean a(m mVar) {
        mVar.getClass();
        return (new SemMultiWindowManager().getMode() & 2) != 0;
    }

    public final void b() {
        LogTagBuildersKt.info(this, hashCode() + " destroyHoney destroyed=" + this.f18285q + " homeHoney=" + this.f18286r + " previewLifecycleObserver=" + this.f18288t);
        if (this.f18285q) {
            return;
        }
        this.f18285q = true;
        c cVar = this.f18288t;
        if (cVar != null) {
            IBinder iBinder = this.f18281m;
            if (iBinder != null) {
                iBinder.unlinkToDeath(cVar, 0);
            }
            this.f18281m = null;
            this.f18288t = null;
            BuildersKt__Builders_commonKt.launch$default(this.f18277i, null, null, new e(this, null), 3, null);
        }
    }

    public final p c() {
        p pVar = this.viewFileUtils;
        if (pVar != null) {
            return pVar;
        }
        gi.k.Z("viewFileUtils");
        throw null;
    }

    public final WindowBounds d() {
        Context context = this.f18275e;
        return ((SingletonEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(context), SingletonEntryPoint.class)).getHoneySpaceUtility().getWindowBound(context);
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0017  */
    public final Object e(Bundle bundle, Continuation continuation) {
        j jVar;
        m mVar;
        Bundle bundle2;
        View homeView;
        Honey honey;
        Resources resources;
        if (continuation instanceof j) {
            jVar = (j) continuation;
            int i6 = jVar.f18261k;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                jVar.f18261k = i6 - Integer.MIN_VALUE;
            } else {
                jVar = new j(this, continuation);
            }
        } else {
            jVar = new j(this, continuation);
        }
        Object currentSpace = jVar.f18259i;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = jVar.f18261k;
        if (i10 != 0) {
            if (i10 == 1) {
                bundle2 = jVar.f18258h;
                m mVar2 = jVar.f18257e;
                uh.a.l0(currentSpace);
                mVar = mVar2;
            } else {
                if (i10 != 2) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                uh.a.l0(currentSpace);
            }
            return Boxing.boxBoolean(true);
        }
        uh.a.l0(currentSpace);
        HoneySpaceManager honeySpaceManager$default = HoneySpaceUtility.DefaultImpls.getHoneySpaceManager$default(this.f18278j, 0, 1, null);
        jVar.f18257e = this;
        jVar.f18258h = bundle;
        jVar.f18261k = 1;
        currentSpace = honeySpaceManager$default.getCurrentSpace(jVar);
        if (currentSpace == coroutine_suspended) {
            return coroutine_suspended;
        }
        mVar = this;
        bundle2 = bundle;
        HoneySpace honeySpace = (HoneySpace) currentSpace;
        if (honeySpace == null || (homeView = honeySpace.getHomeView()) == null) {
            return Boxing.boxBoolean(false);
        }
        if ((homeView.getHeight() == 0 || homeView.getWidth() == 0) && ((honey = mVar.f18286r) == null || (homeView = honey.getView()) == null)) {
            return Boxing.boxBoolean(false);
        }
        View view = homeView;
        String string = bundle2 != null ? bundle2.getString(BnrUtils.FILE_PATH) : null;
        Long lBoxLong = bundle2 != null ? Boxing.boxLong(bundle2.getLong(BnrUtils.BACKUP_TIME)) : null;
        boolean z2 = string != null;
        if (mVar.c().b()) {
            return Boxing.boxBoolean(false);
        }
        Context context = mVar.f18275e;
        Resources resources2 = context.getResources();
        Configuration configuration = resources2 != null ? resources2.getConfiguration() : null;
        Context context2 = view.getContext();
        Configuration configuration2 = (context2 == null || (resources = context2.getResources()) == null) ? null : resources.getConfiguration();
        if (!gi.k.d(configuration != null ? Boxing.boxInt(configuration.semDisplayDeviceType) : null, configuration2 != null ? Boxing.boxInt(configuration2.semDisplayDeviceType) : null) && !z2) {
            LogTagBuildersKt.info(mVar, "skip as device type for launcher and application context mismatch");
            return Boxing.boxBoolean(false);
        }
        if (mVar.c().c()) {
            if (!gi.k.d(configuration2 != null ? Boxing.boxInt(configuration2.orientation) : null, configuration != null ? Boxing.boxInt(configuration.orientation) : null)) {
                LogTagBuildersKt.info(mVar, "Skip when launcher and application's orientation doesn't match");
                return Boxing.boxBoolean(false);
            }
        } else {
            if (!(configuration2 != null && configuration2.orientation == 1)) {
                return Boxing.boxBoolean(false);
            }
        }
        mVar.d().update(context);
        int width = mVar.d().getWidth();
        int height = mVar.d().getHeight();
        StringBuilder sbS = android.support.v4.media.e.s("saveOriginalView ", width, ", ", height, " ");
        sbS.append(view);
        LogTagBuildersKt.info(mVar, sbS.toString());
        CoroutineDispatcher coroutineDispatcher = Dispatchers.getDefault();
        k kVar = new k(mVar, view, string, lBoxLong, width, height, z2, null);
        jVar.f18257e = null;
        jVar.f18258h = null;
        jVar.f18261k = 2;
        if (BuildersKt.withContext(coroutineDispatcher, kVar, jVar) == coroutine_suspended) {
            return coroutine_suspended;
        }
        return Boxing.boxBoolean(true);
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    public final Object f(Continuation continuation) throws InterruptedException {
        l lVar;
        Configuration configuration;
        Object currentSpace;
        Resources resources;
        Configuration configuration2;
        Resources resources2;
        Configuration configuration3;
        if (continuation instanceof l) {
            lVar = (l) continuation;
            int i6 = lVar.f18274k;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                lVar.f18274k = i6 - Integer.MIN_VALUE;
            } else {
                lVar = new l(this, continuation);
            }
        } else {
            lVar = new l(this, continuation);
        }
        Object obj = lVar.f18272i;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = lVar.f18274k;
        mm.n nVar = mm.n.f17980a;
        if (i10 == 0) {
            uh.a.l0(obj);
            Resources resources3 = this.f18275e.getResources();
            configuration = resources3 != null ? resources3.getConfiguration() : null;
            if (c().c()) {
                return nVar;
            }
            HoneySpaceManager honeySpaceManager$default = HoneySpaceUtility.DefaultImpls.getHoneySpaceManager$default(this.f18278j, 0, 1, null);
            lVar.f18270e = this;
            lVar.f18271h = configuration;
            lVar.f18274k = 1;
            currentSpace = honeySpaceManager$default.getCurrentSpace(lVar);
            if (currentSpace == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i10 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            Configuration configuration4 = lVar.f18271h;
            m mVar = lVar.f18270e;
            uh.a.l0(obj);
            configuration = configuration4;
            this = mVar;
            currentSpace = obj;
        }
        HoneySpace honeySpace = (HoneySpace) currentSpace;
        View rootView = honeySpace != null ? honeySpace.getRootView() : null;
        if (rootView == null || rootView.getContext() == null) {
            LogTagBuildersKt.info(this, "waitConfig() context = {" + rootView + "?.context}");
            return nVar;
        }
        Context context = rootView.getContext();
        if ((context == null || (resources2 = context.getResources()) == null || (configuration3 = resources2.getConfiguration()) == null || configuration3.orientation != 1) ? false : true) {
            return nVar;
        }
        for (int i11 = 1; i11 < 11; i11++) {
            LogTagBuildersKt.info(this, "waitConfig() index={" + i11 + "}");
            Thread.sleep(100L);
            Context context2 = rootView.getContext();
            if ((context2 == null || (resources = context2.getResources()) == null || (configuration2 = resources.getConfiguration()) == null || configuration2.orientation != 1) ? false : true) {
                break;
            }
            if (configuration != null && configuration.orientation == 1) {
                break;
            }
        }
        return nVar;
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f18279k;
    }
}
