package r9;

import android.content.Context;
import android.graphics.Insets;
import android.util.Log;
import android.view.DragEvent;
import android.view.KeyEvent;
import android.view.LayoutInflater;
import android.view.View;
import android.view.WindowInsets;
import android.view.WindowManager;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.RelativeLayout;
import android.widget.TextView;
import androidx.databinding.DataBindingUtil;
import androidx.lifecycle.Lifecycle;
import androidx.lifecycle.LifecycleOwner;
import androidx.lifecycle.LifecycleRegistry;
import androidx.recyclerview.widget.LinearLayoutManager;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.search.ui.honeypot.presentation.content.ContentsViewModel;
import com.honeyspace.search.ui.honeypot.presentation.content.animatable.EnterAnimateRecyclerView;
import com.honeyspace.search.ui.honeypot.presentation.control.GestureControlView;
import com.honeyspace.search.ui.honeypot.presentation.input.InputViewModel;
import com.honeyspace.ui.common.ModelFeature;
import com.sec.android.app.launcher.R;
import d9.i0;
import d9.w;
import d9.z0;
import java.lang.ref.WeakReference;
import java.util.WeakHashMap;
import javax.inject.Inject;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.flow.MutableStateFlow;
import s9.g0;
import s9.o0;
import s9.p0;
import y0.n0;
import y0.y0;

/* JADX INFO: loaded from: classes.dex */
public final class q implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final aa.g f21437e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final p0 f21438h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final y9.a f21439i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final y9.b f21440j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public Insets f21441k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public p9.d f21442l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public z0 f21443m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public int f21444n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public int f21445o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final float f21446p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final float f21447q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final float f21448r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final float f21449s;

    @Inject
    public q(aa.g gVar, p0 p0Var, y9.a aVar, y9.b bVar) {
        gi.k.m(gVar, "inputUI");
        gi.k.m(p0Var, "contentsUI");
        gi.k.m(aVar, "gestureController");
        gi.k.m(bVar, "sipController");
        this.f21437e = gVar;
        this.f21438h = p0Var;
        this.f21439i = aVar;
        this.f21440j = bVar;
        this.f21441k = Insets.NONE;
        this.f21444n = -1;
        this.f21445o = 1;
        this.f21446p = 0.94f;
        this.f21447q = 0.3f;
        this.f21448r = 1.43f;
        this.f21449s = 3.0f;
    }

    public final View a(Context context, LifecycleOwner lifecycleOwner, final InputViewModel inputViewModel, ContentsViewModel contentsViewModel) {
        gi.k.m(context, "context");
        gi.k.m(lifecycleOwner, "uiLifecycleOwner");
        gi.k.m(inputViewModel, "inputViewModel");
        gi.k.m(contentsViewModel, "contentsViewModel");
        f(context);
        int i6 = 0;
        z0 z0Var = (z0) DataBindingUtil.inflate(LayoutInflater.from(context), R.layout.searchscreen_pot_view, null, false);
        this.f21443m = z0Var;
        FrameLayout frameLayout = z0Var.f8617i;
        gi.k.l(frameLayout, "searchScreen.inputArea");
        aa.g gVar = this.f21437e;
        gVar.getClass();
        final y9.b bVar = this.f21440j;
        gi.k.m(bVar, "sipController");
        gVar.f277m = bVar;
        gVar.f276l = inputViewModel;
        i0 i0Var = (i0) DataBindingUtil.inflate(LayoutInflater.from(frameLayout.getContext()), R.layout.input_layout, new FrameLayout(frameLayout.getContext()), false);
        frameLayout.addView(i0Var.getRoot());
        i0Var.setLifecycleOwner(lifecycleOwner);
        i0Var.c(inputViewModel);
        i0Var.f8468j.setOnClickListener(new e2.a(12, gVar));
        i0Var.f8469k.setOnClickListener(new v1.d(11, bVar, gVar));
        TextView.OnEditorActionListener onEditorActionListener = new TextView.OnEditorActionListener() { // from class: aa.b
            @Override // android.widget.TextView.OnEditorActionListener
            public final boolean onEditorAction(TextView textView, int i10, KeyEvent keyEvent) {
                InputViewModel inputViewModel2 = inputViewModel;
                gi.k.m(inputViewModel2, "$inputViewModel");
                y9.b bVar2 = bVar;
                gi.k.m(bVar2, "$sipController");
                i9.c.f14208e.f(SALogging.Constants.Screen.HOME_FOLDER_PAGE, "SIP_ENTER");
                CharSequence text = textView.getText();
                if (!(text == null || text.length() == 0)) {
                    CharSequence text2 = textView.getText();
                    gi.k.l(text2, "textView.text");
                    if (!dn.n.s0(text2)) {
                        inputViewModel2.c();
                        bVar2.a(true);
                    }
                }
                return true;
            }
        };
        EditText editText = i0Var.f8466h;
        editText.setOnEditorActionListener(onEditorActionListener);
        if (inputViewModel.f6357s.f11638a) {
            editText.setOnDragListener(new View.OnDragListener() { // from class: aa.c
                @Override // android.view.View.OnDragListener
                public final boolean onDrag(View view, DragEvent dragEvent) {
                    return true;
                }
            });
        }
        editText.setFilters(gVar.f282r);
        i0Var.f8465e.setOnClickListener(new androidx.picker.widget.o(inputViewModel, bVar, 2, gVar));
        WeakReference weakReference = new WeakReference(editText);
        gVar.f279o = weakReference;
        Log.i("InputUI", "bind: input=" + weakReference.get());
        aa.e eVar = gVar.f281q;
        gi.k.m(eVar, "viewProvider");
        bVar.f25995e = eVar;
        gVar.f278n = i0Var;
        RelativeLayout relativeLayout = z0Var.f8615e;
        gi.k.l(relativeLayout, "searchScreen.contentArea");
        p0 p0Var = this.f21438h;
        p0Var.getClass();
        p0Var.f22254m = contentsViewModel;
        w wVar = (w) DataBindingUtil.inflate(LayoutInflater.from(relativeLayout.getContext()), R.layout.content_layout, new FrameLayout(relativeLayout.getContext()), false);
        relativeLayout.addView(wVar.getRoot());
        wVar.setLifecycleOwner(lifecycleOwner);
        EnterAnimateRecyclerView enterAnimateRecyclerView = wVar.f8597e;
        p0Var.f22248g = enterAnimateRecyclerView;
        if (enterAnimateRecyclerView != null) {
            enterAnimateRecyclerView.setItemViewCacheSize(10);
        }
        gi.k.l(enterAnimateRecyclerView, "this");
        p0.b(enterAnimateRecyclerView);
        enterAnimateRecyclerView.getRootView().getContext();
        enterAnimateRecyclerView.setLayoutManager(new LinearLayoutManager());
        enterAnimateRecyclerView.setAdapter(new t9.b());
        enterAnimateRecyclerView.addItemDecoration(new c2.d(p0Var));
        enterAnimateRecyclerView.setItemAnimator(null);
        WeakHashMap weakHashMap = y0.f25901a;
        int i10 = 1;
        if (n0.b(enterAnimateRecyclerView)) {
            enterAnimateRecyclerView.addOnAttachStateChangeListener(new g0(enterAnimateRecyclerView, p0Var, i10));
        } else {
            CoroutineScopeKt.cancel$default(p0Var.f22252k, null, 1, null);
        }
        contentsViewModel.f6331p = new s9.n0(wVar, p0Var, enterAnimateRecyclerView);
        p0Var.f22249h = relativeLayout.findViewById(R.id.no_recent_searches);
        GestureControlView gestureControlView = z0Var.f8616h;
        y9.a aVar = this.f21439i;
        gestureControlView.setGestureController(aVar);
        z0Var.f8618j.setOnApplyWindowInsetsListener(new o(i6, this, z0Var));
        aVar.f25990q = inputViewModel.f6359u;
        o0 o0Var = p0Var.f22255n;
        gi.k.m(o0Var, "scrollPositionSource");
        aVar.f25988o = o0Var;
        p9.d dVar = this.f21442l;
        if (dVar == null) {
            gi.k.Z("layoutStyle");
            throw null;
        }
        z0Var.d(dVar);
        z0Var.setLifecycleOwner(lifecycleOwner);
        z0Var.c(this.f21441k);
        View root = z0Var.getRoot();
        gi.k.l(root, "root");
        return root;
    }

    public final void b(boolean z2) {
        p0 p0Var = this.f21438h;
        EnterAnimateRecyclerView enterAnimateRecyclerView = p0Var.f22248g;
        if (enterAnimateRecyclerView != null) {
            enterAnimateRecyclerView.setAnimationEnabled(z2);
        }
        aa.g gVar = this.f21437e;
        y9.b bVar = gVar.f277m;
        if (bVar != null) {
            aa.e eVar = gVar.f281q;
            gi.k.m(eVar, "viewProvider");
            bVar.f25995e = eVar;
        }
        InputViewModel inputViewModel = gVar.f276l;
        if (inputViewModel != null && !(inputViewModel.f6354p instanceof aa.m)) {
            inputViewModel.f6354p = new aa.m(inputViewModel.f6345e);
            inputViewModel.f6354p.b((String) inputViewModel.f6353o.getValue());
        }
        InputViewModel inputViewModel2 = gVar.f276l;
        if (inputViewModel2 != null) {
            MutableStateFlow mutableStateFlow = inputViewModel2.f6353o;
            if (((CharSequence) mutableStateFlow.getValue()).length() > 0) {
                LogTagBuildersKt.info(inputViewModel2, "startSearchWith: 0");
                mutableStateFlow.setValue("");
            }
            inputViewModel2.f6356r = true;
        }
        ContentsViewModel contentsViewModel = p0Var.f22254m;
        if (contentsViewModel != null) {
            o9.f fVar = contentsViewModel.f6325j;
            fVar.getClass();
            Lifecycle.Event event = Lifecycle.Event.ON_CREATE;
            LifecycleRegistry lifecycleRegistry = fVar.f18640e;
            lifecycleRegistry.handleLifecycleEvent(event);
            lifecycleRegistry.handleLifecycleEvent(Lifecycle.Event.ON_RESUME);
            contentsViewModel.f6327l.f10624i = null;
        }
    }

    public final void c(h hVar) {
        gi.k.m(hVar, "launcherProvider");
        this.f21437e.f280p = hVar;
    }

    public final void d(h hVar) {
        gi.k.m(hVar, "gestureListener");
        this.f21439i.f25989p = hVar;
    }

    public final void e(p9.d dVar) {
        this.f21442l = dVar;
    }

    public final void f(Context context) {
        Insets insetsIgnoringVisibility;
        Object systemService = context.getSystemService("window");
        gi.k.k(systemService, "null cannot be cast to non-null type android.view.WindowManager");
        WindowManager windowManager = (WindowManager) systemService;
        if (this.f21445o == 3) {
            insetsIgnoringVisibility = windowManager.getCurrentWindowMetrics().getWindowInsets().getInsetsIgnoringVisibility(WindowInsets.Type.statusBars() | WindowInsets.Type.displayCutout());
        } else {
            insetsIgnoringVisibility = windowManager.getCurrentWindowMetrics().getWindowInsets().getInsetsIgnoringVisibility(WindowInsets.Type.statusBars() | WindowInsets.Type.navigationBars() | (ModelFeature.Companion.isTabletModel() ? 0 : WindowInsets.Type.displayCutout()));
        }
        this.f21441k = insetsIgnoringVisibility;
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return "SearchUI";
    }
}
