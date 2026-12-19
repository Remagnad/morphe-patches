package qk;

import android.app.Activity;
import android.app.SearchManager;
import android.app.SemActivityTaskManager;
import android.content.ComponentCallbacks2;
import android.content.ComponentName;
import android.content.Context;
import android.graphics.drawable.Drawable;
import android.os.Bundle;
import android.os.UserHandle;
import android.view.Display;
import android.view.KeyEvent;
import android.view.LayoutInflater;
import android.view.View;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.ImageView;
import androidx.databinding.DataBindingUtil;
import androidx.databinding.ViewDataBinding;
import androidx.lifecycle.MutableLiveData;
import androidx.lifecycle.ViewModelLazy;
import androidx.recyclerview.widget.RecyclerView;
import androidx.recyclerview.widget.k1;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.OverlayAppsHelper;
import com.honeyspace.sdk.HoneyData;
import com.honeyspace.sdk.source.entity.ComponentKey;
import com.honeyspace.sdk.source.entity.IconItem;
import com.honeyspace.ui.common.SPayHandler;
import com.honeyspace.ui.common.entity.HoneyPot;
import com.samsung.app.honeyspace.edge.fromrecent.entity.FromRecentItem;
import com.samsung.app.honeyspace.edge.fromrecent.presentation.FromRecentSearchView;
import com.samsung.app.honeyspace.edge.fromrecent.viewmodel.FromRecentViewModel;
import com.sec.android.app.launcher.R;
import java.util.Iterator;
import java.util.List;
import javax.inject.Inject;
import kotlin.jvm.internal.a0;
import kotlinx.coroutines.flow.FlowKt;
import of.p2;

/* JADX INFO: loaded from: classes2.dex */
public final class n extends HoneyPot implements View.OnUnhandledKeyEventListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String f21016e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final ViewModelLazy f21017h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public ok.c f21018i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public c f21019j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final d f21020k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final j f21021l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final mm.j f21022m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public int f21023n;

    @Inject
    public SPayHandler sPayHandler;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    @Inject
    public n(Context context) {
        super(context, null, 2, null);
        gi.k.m(context, "context");
        this.f21016e = "FromRecent.Pot";
        l lVar = new l(this);
        this.f21017h = new ViewModelLazy(a0.a(FromRecentViewModel.class), new r9.l(this, 29), lVar, null, 8, null);
        this.f21020k = new d(this, context);
        this.f21021l = new j(this);
        this.f21022m = gi.k.G(f9.n.f10656m);
        this.f21023n = -1;
    }

    public final int a() {
        Display display = getContext().getDisplay();
        Integer numValueOf = display != null ? Integer.valueOf(display.getRotation()) : null;
        return ((numValueOf != null && numValueOf.intValue() == 0) || (numValueOf != null && numValueOf.intValue() == 2)) ? 1 : 2;
    }

    public final FromRecentViewModel b() {
        return (FromRecentViewModel) this.f21017h.getValue();
    }

    /* JADX WARN: Type inference fix 'apply assigned field type' failed
    java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$PrimitiveArg
    	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
    	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
    	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
     */
    @Override // com.honeyspace.ui.common.entity.HoneyPot
    public final View createView() {
        ImageView imageView;
        ImageView imageView2;
        ImageView imageView3;
        LayoutInflater layoutInflater = getLayoutInflater();
        int i6 = ok.c.f19483k;
        int i10 = 0;
        ok.c cVar = (ok.c) ViewDataBinding.inflateInternal(layoutInflater, R.layout.from_recent_layout, null, false, DataBindingUtil.getDefaultComponent());
        c cVar2 = new c(getContext(), b());
        this.f21019j = cVar2;
        FrameLayout frameLayout = cVar.f19485h;
        gi.k.l(frameLayout, "it.fromRecentHeader");
        Context context = cVar2.f20979e;
        int i11 = 1;
        ok.a aVar = (ok.a) DataBindingUtil.inflate(LayoutInflater.from(context), R.layout.from_recent_header, frameLayout, true);
        cVar2.f20982j = aVar.f19468e;
        cVar2.f20983k = aVar.f19469h;
        cVar2.f20984l = aVar.f19471j;
        cVar2.f20985m = aVar.f19472k;
        cVar2.f20986n = aVar.f19474m;
        aVar.c(cVar2.f20980h);
        aVar.setLifecycleOwner(this);
        String string = context.getResources().getString(R.string.tts_button);
        gi.k.l(string, "context.resources.getString(R.string.tts_button)");
        FrameLayout frameLayout2 = cVar2.f20982j;
        if (frameLayout2 != null) {
            frameLayout2.setContentDescription(((Object) frameLayout2.getContentDescription()) + " " + string);
        }
        FrameLayout frameLayout3 = cVar2.f20984l;
        if (frameLayout3 != null) {
            frameLayout3.setContentDescription(((Object) frameLayout3.getContentDescription()) + " " + string);
        }
        int color = context.getResources().getColor(R.color.header_title_text_color, null);
        ImageView imageView4 = cVar2.f20983k;
        if (imageView4 != null) {
            imageView4.setColorFilter(color);
        }
        ImageView imageView5 = cVar2.f20985m;
        if (imageView5 != null) {
            imageView5.setColorFilter(color);
        }
        cVar2.f20988p.setValue(cVar2, c.f20978u[0], Integer.valueOf(context.getResources().getColor(R.color.header_title_text_color, null)));
        FromRecentSearchView fromRecentSearchView = cVar2.f20986n;
        if (fromRecentSearchView != null && (imageView3 = fromRecentSearchView.D) != null) {
            imageView3.setVisibility(0);
            imageView3.setColorFilter(cVar2.a());
            imageView3.setOnClickListener(new qj.i(2, cVar2));
            imageView3.getDrawable().setAutoMirrored(true);
            Drawable background = imageView3.getBackground();
            gi.k.l(background, "background");
            cVar2.b(background);
        }
        FromRecentSearchView fromRecentSearchView2 = cVar2.f20986n;
        if (fromRecentSearchView2 != null && (imageView2 = (ImageView) fromRecentSearchView2.findViewById(R.id.search_close_btn)) != null) {
            imageView2.setColorFilter(cVar2.a());
            Drawable background2 = imageView2.getBackground();
            gi.k.l(background2, "background");
            cVar2.b(background2);
        }
        FromRecentSearchView fromRecentSearchView3 = cVar2.f20986n;
        EditText editText = fromRecentSearchView3 != null ? (EditText) fromRecentSearchView3.findViewById(R.id.search_src_text) : null;
        cVar2.f20987o = editText;
        if (editText != null) {
            editText.setTextColor(cVar2.a());
            editText.setHintTextColor(editText.getContext().getResources().getColor(R.color.hint_text_color, null));
            editText.setPrivateImeOptions("disableEmoticonInput=true");
        }
        FromRecentSearchView fromRecentSearchView4 = cVar2.f20986n;
        if (fromRecentSearchView4 != null) {
            fromRecentSearchView4.setOnQueryTextListener(new oj.i(cVar2, i11));
        }
        Object systemService = context.getSystemService(OverlayAppsHelper.DATA_SEARCH);
        gi.k.k(systemService, "null cannot be cast to non-null type android.app.SearchManager");
        SearchManager searchManager = (SearchManager) systemService;
        ComponentName componentName = new ComponentName(context.getPackageName(), "com.samsung.app.honeyspace.edge.fromrecent.FromRecentActivity");
        FromRecentSearchView fromRecentSearchView5 = cVar2.f20986n;
        if (fromRecentSearchView5 != null) {
            fromRecentSearchView5.setSearchableInfo(searchManager.getSearchableInfo(componentName));
        }
        FromRecentSearchView fromRecentSearchView6 = cVar2.f20986n;
        if (fromRecentSearchView6 != null && (imageView = (ImageView) fromRecentSearchView6.findViewById(R.id.search_voice_btn)) != null) {
            imageView.setColorFilter(cVar2.a());
            Context context2 = imageView.getContext();
            ComponentCallbacks2 componentCallbacks2 = context2 instanceof Activity ? (Activity) context2 : null;
            if (componentCallbacks2 == null) {
                throw new IllegalStateException("Invalid Activity".toString());
            }
            androidx.activity.result.d dVarRegisterForActivityResult = ((androidx.activity.result.c) componentCallbacks2).registerForActivityResult(new c.c(), new n0.f(18, cVar2));
            gi.k.l(dVarRegisterForActivityResult, "activity as ActivityResu…allback(it)\n            }");
            cVar2.f20991s = dVarRegisterForActivityResult;
            imageView.setOnClickListener(new v1.d(27, imageView, cVar2));
            Drawable background3 = imageView.getBackground();
            gi.k.l(background3, "background");
            cVar2.b(background3);
        }
        c cVar3 = this.f21019j;
        if (cVar3 == null) {
            gi.k.Z("fromRecentHeader");
            throw null;
        }
        FromRecentSearchView fromRecentSearchView7 = cVar3.f20986n;
        if (fromRecentSearchView7 != null) {
            fromRecentSearchView7.addOnUnhandledKeyEventListener(this);
        }
        cVar.c(b());
        RecyclerView recyclerView = cVar.f19486i;
        gi.k.l(recyclerView, "listContainer");
        b bVar = new b(getContext(), this, b().c(), b().d(), b().m(), b().j(), this.f21021l);
        bVar.h(this.f21020k);
        FlowKt.launchIn(FlowKt.onEach(b().h(), new e(bVar, recyclerView, null)), getHoneyPotScope());
        FlowKt.launchIn(FlowKt.onEach(b().f(), new f(bVar, recyclerView, null)), getHoneyPotScope());
        FlowKt.launchIn(FlowKt.onEach(b().g(), new g(bVar, recyclerView, null)), getHoneyPotScope());
        FlowKt.launchIn(FlowKt.onEach(b().i(), new h(bVar, recyclerView, null)), getHoneyPotScope());
        FlowKt.launchIn(FlowKt.onEach(b().l(), new i(bVar, this, null)), getHoneyPotScope());
        Bundle bundleData = getHoneyData().getBundleData();
        ComponentName componentName2 = bundleData != null ? (ComponentName) bundleData.getParcelable("split_component_name", ComponentName.class) : null;
        Bundle bundleData2 = getHoneyData().getBundleData();
        int i12 = bundleData2 != null ? bundleData2.getInt("split_task_user_id") : UserHandle.semGetMyUserId();
        Bundle bundleData3 = getHoneyData().getBundleData();
        int i13 = bundleData3 != null ? bundleData3.getInt("split_task_id") : -1;
        LogTagBuildersKt.info(this, "getContainerAdapter extra data: cn=" + componentName2 + ", userId=" + i12 + ", taskId=" + i13);
        if (componentName2 != null) {
            UserHandle userHandleSemOf = UserHandle.semOf(i12);
            gi.k.l(userHandleSemOf, "semOf(userId)");
            bVar.j(uh.a.O(new mm.f(new ComponentKey(componentName2, userHandleSemOf), Integer.valueOf(i13))));
        }
        recyclerView.setVisibility(4);
        recyclerView.setAdapter(bVar);
        k1 adapter = recyclerView.getAdapter();
        gi.k.k(adapter, "null cannot be cast to non-null type com.samsung.app.honeyspace.edge.fromrecent.presentation.FromRecentAdapter");
        recyclerView.setLayoutManager(((b) adapter).d());
        recyclerView.seslSetGoToTopEnabled(true, !zl.b.M(getContext()));
        recyclerView.setOnTouchListener(new androidx.picker.features.composable.widget.b(13, this));
        recyclerView.setItemAnimator(new oj.c(1));
        cVar.setLifecycleOwner(this);
        this.f21018i = cVar;
        b().w.observeForever(new p2(1, new k(this, i11)));
        b().A.observeForever(new p2(2, new k(this, i10)));
        ok.c cVar4 = this.f21018i;
        if (cVar4 == null) {
            gi.k.Z("binding");
            throw null;
        }
        cVar4.f19486i.addOnLayoutChangeListener(new bi.f(i11, this));
        b().p(a());
        ok.c cVar5 = this.f21018i;
        if (cVar5 == null) {
            gi.k.Z("binding");
            throw null;
        }
        View root = cVar5.getRoot();
        gi.k.l(root, "binding.root");
        return root;
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot, com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f21016e;
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot, com.honeyspace.sdk.Honey
    public final void onCreate() {
        super.onCreate();
        FromRecentViewModel fromRecentViewModelB = b();
        List<Object> data = getHoneyData().getData();
        Object obj = data != null ? data.get(0) : null;
        gi.k.k(obj, "null cannot be cast to non-null type kotlin.Int");
        fromRecentViewModelB.n(((Integer) obj).intValue());
        ((SemActivityTaskManager) this.f21022m.getValue()).registerTaskChangeCallback(b().k());
        SPayHandler sPayHandler = this.sPayHandler;
        if (sPayHandler != null) {
            sPayHandler.updateSpayHandler(false, true);
        } else {
            gi.k.Z("sPayHandler");
            throw null;
        }
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot, com.honeyspace.ui.common.entity.HoneyUIComponent, com.honeyspace.sdk.Honey
    public final void onDestroy() {
        Iterator it = ((Iterable) b().f8027m.getValue()).iterator();
        while (it.hasNext()) {
            IconItem item = ((FromRecentItem) it.next()).getItem();
            MutableLiveData<x0.h> supplier = item != null ? item.getSupplier() : null;
            if (supplier != null) {
                supplier.setValue(null);
            }
        }
        Iterator it2 = ((Iterable) b().f8029o.getValue()).iterator();
        while (it2.hasNext()) {
            IconItem item2 = ((FromRecentItem) it2.next()).getItem();
            MutableLiveData<x0.h> supplier2 = item2 != null ? item2.getSupplier() : null;
            if (supplier2 != null) {
                supplier2.setValue(null);
            }
        }
        Iterator it3 = ((Iterable) b().f8031q.getValue()).iterator();
        while (it3.hasNext()) {
            IconItem item3 = ((FromRecentItem) it3.next()).getItem();
            MutableLiveData<x0.h> supplier3 = item3 != null ? item3.getSupplier() : null;
            if (supplier3 != null) {
                supplier3.setValue(null);
            }
        }
        ((SemActivityTaskManager) this.f21022m.getValue()).unregisterTaskChangeCallback(b().k());
        super.onDestroy();
    }

    @Override // android.view.View.OnUnhandledKeyEventListener
    public final boolean onUnhandledKeyEvent(View view, KeyEvent keyEvent) {
        if (keyEvent != null && keyEvent.getKeyCode() == 4 && keyEvent.getAction() == 1) {
            FromRecentViewModel fromRecentViewModelB = b();
            if (gi.k.d(fromRecentViewModelB.w.getValue(), Boolean.TRUE)) {
                fromRecentViewModelB.f8037x.setValue("");
                fromRecentViewModelB.f8036v.setValue(Boolean.FALSE);
                return true;
            }
        }
        return false;
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot, com.honeyspace.sdk.Honey
    public final void updateData(HoneyData honeyData) {
        gi.k.m(honeyData, "honeyData");
        super.updateData(honeyData);
        List<Object> data = honeyData.getData();
        if (gi.k.d(data != null ? data.get(0) : null, "config_changed")) {
            b().p(a());
            ok.c cVar = this.f21018i;
            if (cVar == null) {
                gi.k.Z("binding");
                throw null;
            }
            k1 adapter = cVar.f19486i.getAdapter();
            if (adapter != null) {
                adapter.notifyDataSetChanged();
            }
        }
    }
}
