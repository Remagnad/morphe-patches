package tl;

import android.content.Context;
import android.hardware.display.DisplayManager;
import android.util.Log;
import android.view.Display;
import android.view.View;
import android.view.ViewGroup;
import android.view.WindowManager;
import cl.j;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.BackgroundManager;
import com.honeyspace.sdk.FinderScreen;
import com.honeyspace.sdk.Honey;
import com.honeyspace.sdk.HoneyScreen;
import com.honeyspace.sdk.HoneySpaceManager;
import com.honeyspace.sdk.HoneyType;
import com.honeyspace.sdk.database.entity.ItemGroupData;
import com.honeyspace.search.ui.honeypot.presentation.control.GestureControlView;
import com.sec.android.app.launcher.R;
import com.sec.android.app.launcher.search.dex.SearchService;
import gi.k;
import java.util.List;
import java.util.Optional;
import java.util.stream.Stream;
import java.util.stream.StreamSupport;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.internal.z;
import kotlinx.coroutines.CoroutineScope;
import mm.n;
import of.f1;
import y0.b1;
import y0.d1;

/* JADX INFO: loaded from: classes2.dex */
public final class c extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f23317e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ SearchService f23318h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ z f23319i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ HoneySpaceManager f23320j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public c(SearchService searchService, z zVar, HoneySpaceManager honeySpaceManager, Continuation continuation) {
        super(2, continuation);
        this.f23318h = searchService;
        this.f23319i = zVar;
        this.f23320j = honeySpaceManager;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new c(this.f23318h, this.f23319i, this.f23320j, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((c) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(n.f17980a);
    }

    /* JADX WARN: Code duplicated, block: B:22:0x0081  */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r13v0, types: [android.content.Context, com.honeyspace.common.log.LogTag, com.samsung.android.app.SemUiSupportService, com.sec.android.app.launcher.search.dex.SearchService] */
    /* JADX WARN: Type inference fix 'apply assigned field type' failed
    java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$UnknownArg
    	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
    	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
    	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
     */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object objCreateHoneyList$default;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f23317e;
        z zVar = this.f23319i;
        ?? r13 = this.f23318h;
        if (i6 == 0) {
            uh.a.l0(obj);
            Object systemService = r13.getSystemService("display");
            k.k(systemService, "null cannot be cast to non-null type android.hardware.display.DisplayManager");
            Display[] displays = ((DisplayManager) systemService).getDisplays("com.samsung.android.hardware.display.category.DESKTOP");
            k.l(displays, "displays");
            if (!(displays.length == 0)) {
                y3.c cVar = r13.f8195o;
                if (cVar != null && cVar.b()) {
                    Context contextCreateWindowContext = r13.createDisplayContext(displays[0]).createWindowContext(2038, null);
                    k.l(contextCreateWindowContext, "createDisplayContext(dis…ull\n                    )");
                    zVar.f16619e = contextCreateWindowContext;
                    displays[0].getDisplayId();
                    Object systemService2 = ((Context) zVar.f16619e).getSystemService("window");
                    k.k(systemService2, "null cannot be cast to non-null type android.view.WindowManager");
                    r13.f8196p = (WindowManager) systemService2;
                } else {
                    Object systemService3 = r13.getSystemService("window");
                    k.k(systemService3, "null cannot be cast to non-null type android.view.WindowManager");
                    r13.f8196p = (WindowManager) systemService3;
                }
            } else {
                Object systemService4 = r13.getSystemService("window");
                k.k(systemService4, "null cannot be cast to non-null type android.view.WindowManager");
                r13.f8196p = (WindowManager) systemService4;
            }
            HoneySpaceManager honeySpaceManager = this.f23320j;
            Context context = (Context) zVar.f16619e;
            String type = HoneyType.FINDER.getType();
            this.f23317e = 1;
            objCreateHoneyList$default = HoneySpaceManager.DefaultImpls.createHoneyList$default(honeySpaceManager, context, type, null, this, 4, null);
            if (objCreateHoneyList$default == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
            objCreateHoneyList$default = obj;
        }
        List list = (List) objCreateHoneyList$default;
        LogTagBuildersKt.info((LogTag) r13, "onCreate: getHoneyList=" + list);
        r13.getWindow().getDecorView().setVisibility(8);
        ((Context) zVar.f16619e).setTheme(R.style.SearchDexTheme);
        boolean zIsEmpty = list.isEmpty();
        n nVar = n.f17980a;
        if (zIsEmpty) {
            LogTagBuildersKt.info((LogTag) r13, "honeyList is empty");
            Honey honeyCreateAloneHoney = this.f23320j.createAloneHoney((Context) zVar.f16619e, new ItemGroupData(-101, HoneyType.FINDER.getType(), -101, null, 0, 0, 0, null, null, 0, 0.0f, 0.0f, 0.0f, null, 0, 32760, null));
            r13.f8193m = honeyCreateAloneHoney;
            if (honeyCreateAloneHoney == null) {
                LogTagBuildersKt.info((LogTag) r13, "SearchScreen is null");
                return nVar;
            }
        } else {
            r13.f8193m = (Honey) list.get(0);
        }
        Honey honey = r13.f8193m;
        if (honey != null) {
            r9.n nVar2 = (r9.n) honey;
            nVar2.J = 3;
            j jVar = r13.f8198r;
            k.m(jVar, "<set-?>");
            nVar2.G = jVar;
            View view = honey.getView();
            LogTagBuildersKt.info((LogTag) honey, "honey : " + honey);
            View view2 = honey.getView();
            k.m(view2, "<this>");
            Stream stream = StreamSupport.stream(new z4.a(5, new b1(4, new d1(view2, null))), 16, false);
            k.l(stream, "stream({ Spliterators.sp…literator.ORDERED, false)");
            Optional optionalFindFirst = stream.filter(new bf.c(6, f1.H)).findFirst();
            if (optionalFindFirst != null) {
                Log.i("SearchHoneyPot", "register searchServiceController");
                if (optionalFindFirst.isPresent()) {
                    Object obj2 = optionalFindFirst.get();
                    k.k(obj2, "null cannot be cast to non-null type com.honeyspace.search.ui.honeypot.presentation.control.GestureControlView");
                    GestureControlView gestureControlView = (GestureControlView) obj2;
                    r13.f8194n = gestureControlView;
                    y9.a gestureController = gestureControlView.getGestureController();
                    if (gestureController != null) {
                        gestureController.f25987n = r13.f8199s;
                    }
                    GestureControlView gestureControlView2 = r13.f8194n;
                    if (gestureControlView2 != null) {
                        gestureControlView2.setVisibility(0);
                    }
                    GestureControlView gestureControlView3 = r13.f8194n;
                    if (gestureControlView3 != null) {
                        gestureControlView3.setBackgroundResource(R.drawable.search_dex_background);
                    }
                } else {
                    Boxing.boxInt(Log.i("SearchHoneyPot", "Optional is not present"));
                }
            }
            WindowManager.LayoutParams layoutParamsD = SearchService.d(r13, (Context) zVar.f16619e);
            view.setVisibility(0);
            WindowManager windowManager = r13.f8196p;
            if (windowManager != null) {
                Log.i("SearchHoneyPot", "windowManager.addView");
                windowManager.addView(view, layoutParamsD);
            }
            HoneyScreen.DefaultImpls.show$default((HoneyScreen) honey, FinderScreen.Normal.INSTANCE, false, null, 6, null);
            nVar2.preShown(true);
            nVar2.onShown();
        }
        BackgroundManager backgroundManager = r13.backgroundManager;
        if (backgroundManager == 0) {
            k.Z("backgroundManager");
            throw null;
        }
        View rootView = r13.getWindow().getDecorView().getRootView();
        k.k(rootView, "null cannot be cast to non-null type android.view.ViewGroup");
        backgroundManager.addViews(r13, (ViewGroup) rootView, r13.getLifecycle());
        return nVar;
    }
}
