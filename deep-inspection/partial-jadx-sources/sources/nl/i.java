package nl;

import android.content.Context;
import android.os.Bundle;
import android.view.SurfaceControlViewHost;
import android.view.View;
import com.honeyspace.common.di.SingletonEntryPoint;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.reflection.WindowManagerLayoutParamReflection;
import com.honeyspace.common.ui.window.WindowBounds;
import com.honeyspace.common.utils.ContextExtensionKt;
import com.honeyspace.common.utils.HoneySpaceUtility;
import com.honeyspace.sdk.Honey;
import com.honeyspace.sdk.HoneyData;
import com.honeyspace.sdk.HoneySpaceManager;
import com.honeyspace.sdk.HoneyType;
import com.samsung.android.honeyboard.plugins.board.BoardRequestInfo;
import dagger.hilt.EntryPoints;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.internal.x;
import kotlin.jvm.internal.z;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.CoroutineDispatcher;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.Dispatchers;

/* JADX INFO: loaded from: classes2.dex */
public final class i extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public z f18253e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f18254h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public /* synthetic */ Object f18255i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ m f18256j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public i(m mVar, Continuation continuation) {
        super(2, continuation);
        this.f18256j = mVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        i iVar = new i(this.f18256j, continuation);
        iVar.f18255i = obj;
        return iVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((i) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        CoroutineScope coroutineScope;
        z zVar;
        Context context;
        Object objCreateHoneyList$default;
        Object objWithContext;
        int i6;
        int i10;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i11 = this.f18254h;
        m mVar = this.f18256j;
        if (i11 != 0) {
            if (i11 == 1) {
                z zVar2 = this.f18253e;
                CoroutineScope coroutineScope2 = (CoroutineScope) this.f18255i;
                uh.a.l0(obj);
                zVar = zVar2;
                coroutineScope = coroutineScope2;
                objCreateHoneyList$default = obj;
            } else {
                if (i11 != 2) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                CoroutineScope coroutineScope3 = (CoroutineScope) this.f18255i;
                uh.a.l0(obj);
                coroutineScope = coroutineScope3;
                objWithContext = obj;
            }
            CoroutineScopeKt.cancel$default(coroutineScope, null, 1, null);
            return mm.n.f17980a;
        }
        uh.a.l0(obj);
        coroutineScope = (CoroutineScope) this.f18255i;
        int i12 = mVar.f18275e.getResources().getConfiguration().orientation;
        zVar = new z();
        zVar.f16619e = mVar.d();
        LogTagBuildersKt.info(mVar, "drawAsync() update window bound");
        boolean zC = mVar.c().c();
        Context context2 = mVar.f18275e;
        if (!zC && i12 == 2) {
            context = context2;
        } else if (m.a(mVar)) {
            Context contextCreateWindowContext = context2.createWindowContext(new WindowManagerLayoutParamReflection().getTypeNaviPanel(), null);
            gi.k.l(contextCreateWindowContext, "appContext.createWindowC…                        )");
            WindowBounds windowBound = ((SingletonEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(context2), SingletonEntryPoint.class)).getHoneySpaceUtility().getWindowBound(contextCreateWindowContext);
            windowBound.update(contextCreateWindowContext);
            zVar.f16619e = windowBound;
            context = contextCreateWindowContext;
        } else {
            ((WindowBounds) zVar.f16619e).update(context2);
            context = context2;
        }
        if (!mVar.c().c()) {
            context.getResources().getConfiguration().orientation = 1;
        }
        HoneySpaceManager honeySpaceManager$default = HoneySpaceUtility.DefaultImpls.getHoneySpaceManager$default(mVar.f18278j, 0, 1, null);
        String type = HoneyType.HOME_SCREEN.getType();
        this.f18255i = coroutineScope;
        this.f18253e = zVar;
        this.f18254h = 1;
        objCreateHoneyList$default = HoneySpaceManager.DefaultImpls.createHoneyList$default(honeySpaceManager$default, context, type, null, this, 4, null);
        if (objCreateHoneyList$default == coroutine_suspended) {
            return coroutine_suspended;
        }
        List list = (List) objCreateHoneyList$default;
        Honey honey = list.isEmpty() ^ true ? (Honey) list.get(0) : null;
        mVar.f18286r = honey;
        if (honey != null) {
            Bundle bundle = new Bundle();
            bundle.putBoolean(BoardRequestInfo.VALUE_BOARD_SEARCH_PREVIEW_TYPE_PREVIEW, true);
            honey.updateData(new HoneyData(0, null, bundle, null, 11, null));
        }
        Honey honey2 = mVar.f18286r;
        if (honey2 != null) {
            honey2.setEnableDrawingMonitor();
        }
        Honey honey3 = mVar.f18286r;
        View view = honey3 != null ? honey3.getView() : null;
        x xVar = new x();
        xVar.f16617e = ((WindowBounds) zVar.f16619e).getWidth();
        x xVar2 = new x();
        int height = ((WindowBounds) zVar.f16619e).getHeight();
        xVar2.f16617e = height;
        int i13 = xVar.f16617e;
        int i14 = mVar.f18282n;
        int i15 = mVar.f18283o;
        StringBuilder sbS = android.support.v4.media.e.s("drawAsync ", i13, " ", height, " ");
        i4.e.u(sbS, i14, " ", i15, " ");
        sbS.append(view);
        LogTagBuildersKt.info(mVar, sbS.toString());
        if (!mVar.c().c() && (i6 = xVar2.f16617e) < (i10 = xVar.f16617e)) {
            xVar2.f16617e = i10;
            xVar.f16617e = i6;
        }
        if (view != null) {
            view.measure(0, 0);
            float f10 = mVar.f18282n / xVar.f16617e;
            float f11 = mVar.f18283o / xVar2.f16617e;
            view.setScaleX(f10);
            view.setScaleY(f11);
            view.setPivotX(0.0f);
            view.setPivotY(0.0f);
            float f12 = mVar.f18282n - (f10 * xVar.f16617e);
            float f13 = 2;
            view.setTranslationX(f12 / f13);
            view.setTranslationY((mVar.f18283o - (f11 * xVar2.f16617e)) / f13);
            SurfaceControlViewHost surfaceControlViewHost = mVar.f18287s;
            if (surfaceControlViewHost != null) {
                surfaceControlViewHost.setView(view, xVar.f16617e, xVar2.f16617e);
            }
            CoroutineDispatcher coroutineDispatcher = Dispatchers.getDefault();
            h hVar = new h(mVar, view, xVar, xVar2, null);
            this.f18255i = coroutineScope;
            this.f18253e = null;
            this.f18254h = 2;
            objWithContext = BuildersKt.withContext(coroutineDispatcher, hVar, this);
            if (objWithContext == coroutine_suspended) {
                return coroutine_suspended;
            }
        }
        CoroutineScopeKt.cancel$default(coroutineScope, null, 1, null);
        return mm.n.f17980a;
    }
}
