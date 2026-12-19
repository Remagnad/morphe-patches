package i8;

import android.content.Context;
import android.content.res.Resources;
import android.graphics.Bitmap;
import android.graphics.Rect;
import android.os.Trace;
import android.view.LayoutInflater;
import android.view.SemBlurInfo;
import android.view.View;
import android.view.ViewGroup;
import android.view.animation.Animation;
import android.widget.ImageView;
import androidx.databinding.DataBindingUtil;
import androidx.databinding.ViewDataBinding;
import androidx.lifecycle.DefaultLifecycleObserver;
import androidx.lifecycle.Lifecycle;
import androidx.lifecycle.LifecycleOwner;
import com.honeyspace.common.Rune;
import com.honeyspace.common.di.HoneyGeneratedComponentManager;
import com.honeyspace.common.di.HoneySpaceComponent;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.ExtensionFloat;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.core.background.CapturedBlurView;
import com.honeyspace.sdk.BackgroundManager;
import com.honeyspace.sdk.BackgroundUtils;
import com.honeyspace.sdk.GlobalSettingKeys;
import com.honeyspace.sdk.HomeScreen;
import com.honeyspace.sdk.HoneyBackground;
import com.honeyspace.sdk.HoneyState;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import com.honeyspace.sdk.source.PreferenceDataSource;
import com.sec.android.app.launcher.R;
import dagger.hilt.android.qualifiers.ApplicationContext;
import g1.y;
import gi.k;
import i8.g;
import i8.o;
import java.util.HashMap;
import java.util.LinkedHashMap;
import java.util.Map;
import java.util.WeakHashMap;
import javax.inject.Inject;
import javax.inject.Provider;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Dispatchers;
import kotlinx.coroutines.flow.FlowKt;
import y0.n0;
import y0.y0;

/* JADX INFO: loaded from: classes.dex */
public final class g implements BackgroundManager, LogTag {

    @Inject
    public BackgroundUtils backgroundUtils;

    @Inject
    public Provider<o> capturedBlurViewModel;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f14127e;

    @Inject
    public HoneyGeneratedComponentManager<HoneySpaceComponent> generatedComponentManager;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final String f14128h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final HashMap f14129i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final HashMap f14130j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final HashMap f14131k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final HashMap f14132l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final HashMap f14133m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final HashMap f14134n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final HashMap f14135o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final HashMap f14136p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final HashMap f14137q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final HashMap f14138r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public ImageView f14139s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final mm.j f14140t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public final LinkedHashMap f14141u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public boolean f14142v;

    @Inject
    public g(@ApplicationContext Context context, CoroutineScope coroutineScope) {
        gi.k.m(context, "appContext");
        gi.k.m(coroutineScope, "scope");
        this.f14127e = context;
        this.f14128h = "BackgroundManagerImpl";
        this.f14129i = new HashMap();
        this.f14130j = new HashMap();
        this.f14131k = new HashMap();
        this.f14132l = new HashMap();
        this.f14133m = new HashMap();
        this.f14134n = new HashMap();
        this.f14135o = new HashMap();
        this.f14136p = new HashMap();
        this.f14137q = new HashMap();
        this.f14138r = new HashMap();
        this.f14140t = gi.k.G(new f(this));
        mm.j jVarG = gi.k.G(new y(15, this));
        this.f14141u = new LinkedHashMap();
        FlowKt.launchIn(FlowKt.flowOn(FlowKt.onEach(((GlobalSettingsDataSource) jVarG.getValue()).get(GlobalSettingKeys.INSTANCE.getREDUCE_TRANSPARENCY_ENABLED()), new b(this, null)), Dispatchers.getMain()), coroutineScope);
    }

    public static void a(g gVar, ImageView imageView) {
        gi.k.m(gVar, "this$0");
        gi.k.m(imageView, "$this_apply");
        LogTagBuildersKt.info(gVar, "wallpaperShowAndFadeout, end");
        imageView.semSetBlurInfo(new SemBlurInfo.Builder(0).build());
        imageView.setVisibility(8);
    }

    public static final void b(g gVar, int i6) {
        HashMap map = gVar.f14130j;
        View view = (View) map.get(Integer.valueOf(i6));
        if (view != null) {
            ViewExtensionKt.removeFromParent(view);
        }
        map.remove(Integer.valueOf(i6));
        gVar.f14137q.remove(Integer.valueOf(i6));
        gVar.f14138r.remove(Integer.valueOf(i6));
        gVar.f14132l.remove(Integer.valueOf(i6));
        gVar.f14133m.remove(Integer.valueOf(i6));
    }

    public static float g(HashMap map, int i6) {
        Float fValueOf = (Float) map.get(Integer.valueOf(i6));
        if (fValueOf == null) {
            fValueOf = Float.valueOf(0.0f);
        }
        return fValueOf.floatValue();
    }

    public static float h(float f10, float f11, float f12, boolean z2) {
        if (z2) {
            return (ExtensionFloat.INSTANCE.comp(f10) * f12) + (f11 * f10);
        }
        return (f10 * f12) + (ExtensionFloat.INSTANCE.comp(f10) * f11);
    }

    @Override // com.honeyspace.sdk.BackgroundManager
    public final void addViews(final Context context, ViewGroup viewGroup, final Lifecycle lifecycle) {
        gi.k.m(context, "context");
        gi.k.m(viewGroup, "root");
        gi.k.m(lifecycle, "lifecycle");
        LogTagBuildersKt.info(this, "addView: context = " + context + " , hashcode = " + context.hashCode());
        HashMap map = this.f14129i;
        if (!map.containsKey(Integer.valueOf(context.hashCode()))) {
            lifecycle.addObserver(new DefaultLifecycleObserver() { // from class: com.honeyspace.core.background.BackgroundManagerImpl$addScrimView$observer$1
                @Override // androidx.lifecycle.DefaultLifecycleObserver, androidx.lifecycle.FullLifecycleObserver
                public final void onDestroy(LifecycleOwner lifecycleOwner) {
                    k.m(lifecycleOwner, "owner");
                    Context context2 = context;
                    String str = "scrimView: destroy(" + context2 + ", " + context2.hashCode() + ")";
                    g gVar = this.f5825e;
                    LogTagBuildersKt.info(gVar, str);
                    super.onDestroy(lifecycleOwner);
                    int iHashCode = context2.hashCode();
                    HashMap map2 = gVar.f14129i;
                    View view = (View) map2.get(Integer.valueOf(iHashCode));
                    if (view != null) {
                        ViewExtensionKt.removeFromParent(view);
                    }
                    map2.remove(Integer.valueOf(iHashCode));
                    gVar.f14136p.remove(Integer.valueOf(iHashCode));
                    gVar.f14131k.remove(Integer.valueOf(iHashCode));
                    gVar.f14135o.remove(Integer.valueOf(iHashCode));
                }
            });
            r rVar = new r(context, d());
            map.put(Integer.valueOf(context.hashCode()), rVar);
            viewGroup.addView(rVar, 0);
        }
        Rune.Companion companion = Rune.Companion;
        if (companion.getSUPPORT_REALTIME_BLUR()) {
            HashMap map2 = this.f14130j;
            if (!map2.containsKey(Integer.valueOf(context.hashCode()))) {
                s sVar = new s(context, d(), null);
                map2.put(Integer.valueOf(context.hashCode()), sVar);
                viewGroup.addView(sVar, 0);
                lifecycle.addObserver(new DefaultLifecycleObserver() { // from class: com.honeyspace.core.background.BackgroundManagerImpl$addWallpaperBlurView$observer$1
                    @Override // androidx.lifecycle.DefaultLifecycleObserver, androidx.lifecycle.FullLifecycleObserver
                    public final void onDestroy(LifecycleOwner lifecycleOwner) {
                        k.m(lifecycleOwner, "owner");
                        Context context2 = context;
                        String str = "WallpaperBlurView: destroy(" + context2 + ", " + context2.hashCode() + ")";
                        g gVar = this.f5827e;
                        LogTagBuildersKt.info(gVar, str);
                        super.onDestroy(lifecycleOwner);
                        g.b(gVar, context2.hashCode());
                        gVar.f14141u.remove(Integer.valueOf(context2.hashCode()));
                    }

                    @Override // androidx.lifecycle.DefaultLifecycleObserver, androidx.lifecycle.FullLifecycleObserver
                    public final void onPause(LifecycleOwner lifecycleOwner) {
                        k.m(lifecycleOwner, "owner");
                        super.onPause(lifecycleOwner);
                        this.f5827e.f14141u.put(Integer.valueOf(context.hashCode()), Boolean.FALSE);
                    }

                    @Override // androidx.lifecycle.DefaultLifecycleObserver, androidx.lifecycle.FullLifecycleObserver
                    public final void onResume(LifecycleOwner lifecycleOwner) {
                        k.m(lifecycleOwner, "owner");
                        super.onResume(lifecycleOwner);
                        g gVar = this.f5827e;
                        gVar.f14141u.put(Integer.valueOf(context.hashCode()), Boolean.TRUE);
                        if (gVar.f14142v) {
                            gVar.updateEffectByReduceTransparency();
                        }
                    }
                });
            }
        } else if (companion.getSUPPORT_CAPTURED_BLUR()) {
            j jVar = new j();
            o oVar = (o) f().get();
            int iHashCode = context.hashCode();
            oVar.getClass();
            oVar.f14163k.put(Integer.valueOf(iHashCode), jVar);
            LayoutInflater layoutInflaterFrom = LayoutInflater.from(context);
            int i6 = m8.a.f17558i;
            m8.a aVar = (m8.a) ViewDataBinding.inflateInternal(layoutInflaterFrom, R.layout.captured_blur, null, false, DataBindingUtil.getDefaultComponent());
            aVar.c(jVar);
            Object obj = f().get();
            gi.k.l(obj, "capturedBlurViewModel.get()");
            CapturedBlurView capturedBlurView = aVar.f17559e;
            capturedBlurView.setCapturedBlurViewModel((o) obj);
            capturedBlurView.setBackgroundUtils(d());
            aVar.setLifecycleOwner(new LifecycleOwner() { // from class: i8.a
                @Override // androidx.lifecycle.LifecycleOwner
                public final Lifecycle getLifecycle() {
                    Lifecycle lifecycle2 = lifecycle;
                    gi.k.m(lifecycle2, "$lifecycle");
                    return lifecycle2;
                }
            });
            viewGroup.addView(aVar.getRoot(), 0);
            lifecycle.addObserver(new DefaultLifecycleObserver() { // from class: com.honeyspace.core.background.BackgroundManagerImpl$addCapturedBlurView$observer$1
                @Override // androidx.lifecycle.DefaultLifecycleObserver, androidx.lifecycle.FullLifecycleObserver
                public final void onDestroy(LifecycleOwner lifecycleOwner) {
                    k.m(lifecycleOwner, "owner");
                    Context context2 = context;
                    String str = "capturedBlurView: destroy(" + context2 + ", " + context2.hashCode() + ")";
                    g gVar = this.f5823e;
                    LogTagBuildersKt.info(gVar, str);
                    super.onDestroy(lifecycleOwner);
                    g.b(gVar, context2.hashCode());
                    o oVar2 = (o) gVar.f().get();
                    int iHashCode2 = context2.hashCode();
                    oVar2.f14166n.remove(Integer.valueOf(iHashCode2));
                    oVar2.f14163k.remove(Integer.valueOf(iHashCode2));
                    oVar2.f14167o.remove(Integer.valueOf(iHashCode2));
                }

                @Override // androidx.lifecycle.DefaultLifecycleObserver, androidx.lifecycle.FullLifecycleObserver
                public final void onPause(LifecycleOwner lifecycleOwner) {
                    k.m(lifecycleOwner, "owner");
                    Context context2 = context;
                    String str = "capturedBlurView: pause(" + context2 + ", " + context2.hashCode() + ")";
                    g gVar = this.f5823e;
                    LogTagBuildersKt.info(gVar, str);
                    ((o) gVar.f().get()).f14166n.put(Integer.valueOf(context2.hashCode()), Boolean.FALSE);
                }

                @Override // androidx.lifecycle.DefaultLifecycleObserver, androidx.lifecycle.FullLifecycleObserver
                public final void onResume(LifecycleOwner lifecycleOwner) {
                    k.m(lifecycleOwner, "owner");
                    Context context2 = context;
                    String str = "capturedBlurView: resume(" + context2 + ", " + context2.hashCode() + ")";
                    g gVar = this.f5823e;
                    LogTagBuildersKt.info(gVar, str);
                    o oVar2 = (o) gVar.f().get();
                    oVar2.f14166n.put(Integer.valueOf(context2.hashCode()), Boolean.TRUE);
                    if (oVar2.f14174v) {
                        oVar2.o(true, true);
                        oVar2.k();
                    }
                }
            });
        }
        lifecycle.addObserver(new DefaultLifecycleObserver() { // from class: com.honeyspace.core.background.BackgroundManagerImpl$addActivityDestroyObserver$1
            @Override // androidx.lifecycle.DefaultLifecycleObserver, androidx.lifecycle.FullLifecycleObserver
            public final void onDestroy(LifecycleOwner lifecycleOwner) {
                k.m(lifecycleOwner, "owner");
                Context context2 = context;
                String str = "onDestroy: (" + context2 + ", " + context2.hashCode() + ")";
                g gVar = this.f5821e;
                LogTagBuildersKt.info(gVar, str);
                super.onDestroy(lifecycleOwner);
                gVar.f14134n.remove(Integer.valueOf(context2.hashCode()));
            }
        });
        BackgroundUtils backgroundUtilsD = d();
        mm.j jVar2 = this.f14140t;
        backgroundUtilsD.updateHomeUpBackgroundDimData(((PreferenceDataSource) jVar2.getValue()).getHomeUp().getBackgroundDim().getValue());
        d().updateHomeUpBackgroundBlurData(((PreferenceDataSource) jVar2.getValue()).getHomeUp().getBackgroundBlur().getValue());
        FlowKt.launchIn(FlowKt.onEach(FlowKt.drop(((PreferenceDataSource) jVar2.getValue()).getHomeUp().getBackgroundDim(), 1), new d(this, context, null)), ViewExtensionKt.getViewScope(viewGroup));
        FlowKt.launchIn(FlowKt.onEach(FlowKt.drop(((PreferenceDataSource) jVar2.getValue()).getHomeUp().getBackgroundBlur(), 1), new e(this, context, null)), ViewExtensionKt.getViewScope(viewGroup));
    }

    @Override // com.honeyspace.sdk.BackgroundManager
    public final void addWallpaperView(Context context, ViewGroup viewGroup, Lifecycle lifecycle) {
        gi.k.m(context, "context");
        gi.k.m(viewGroup, "root");
        gi.k.m(lifecycle, "lifecycle");
        ImageView imageView = new ImageView(context);
        imageView.setLayoutParams(new ViewGroup.LayoutParams(-1, -1));
        WeakHashMap weakHashMap = y0.f25901a;
        int i6 = 2;
        if (!n0.c(viewGroup) || viewGroup.isLayoutRequested()) {
            viewGroup.addOnLayoutChangeListener(new f.g((LogTag) this, (Object) imageView, i6));
        } else {
            this.f14139s = imageView;
            imageView.setVisibility(8);
        }
        viewGroup.addView(imageView, 0);
        final androidx.emoji2.text.l lVar = new androidx.emoji2.text.l(this, viewGroup, i6, imageView);
        lifecycle.addObserver(new DefaultLifecycleObserver() { // from class: com.honeyspace.core.background.BackgroundManagerImpl$addWallpaperView$1$observer$1
            @Override // androidx.lifecycle.DefaultLifecycleObserver, androidx.lifecycle.FullLifecycleObserver
            public final void onDestroy(LifecycleOwner lifecycleOwner) {
                k.m(lifecycleOwner, "owner");
                super.onDestroy(lifecycleOwner);
                lVar.run();
            }

            @Override // androidx.lifecycle.DefaultLifecycleObserver, androidx.lifecycle.FullLifecycleObserver
            public final void onStop(LifecycleOwner lifecycleOwner) {
                Animation animation;
                k.m(lifecycleOwner, "owner");
                super.onStop(lifecycleOwner);
                ImageView imageView2 = this.f14139s;
                if (imageView2 == null || (animation = imageView2.getAnimation()) == null) {
                    return;
                }
                animation.cancel();
            }
        });
    }

    public final void c(int i6) {
        s sVar;
        LogTagBuildersKt.info(this, "applyCurrentBackgroundEffect");
        r rVar = (r) this.f14129i.get(Integer.valueOf(i6));
        if (rVar != null) {
            rVar.setAlphaProgress(g(this.f14136p, i6));
        }
        Rune.Companion companion = Rune.Companion;
        boolean support_realtime_blur = companion.getSUPPORT_REALTIME_BLUR();
        HashMap map = this.f14137q;
        if (support_realtime_blur && (sVar = (s) this.f14130j.get(Integer.valueOf(i6))) != null) {
            sVar.a(g(map, i6), g(this.f14138r, i6));
        }
        if (companion.getSUPPORT_CAPTURED_BLUR()) {
            ((o) f().get()).m(g(map, i6), i6);
        }
    }

    /* JADX WARN: Code duplicated, block: B:24:0x009d  */
    @Override // com.honeyspace.sdk.BackgroundManager
    public final void checkAndUpdateBackgroundEffect(Resources resources, int i6, HoneyBackground honeyBackground, boolean z2) {
        boolean z3;
        gi.k.m(honeyBackground, "currentHoneyBackground");
        if (resources == null) {
            resources = this.f14127e.getResources();
        }
        LogTagBuildersKt.info(this, "checkAndUpdateBackgroundEffect: " + honeyBackground + ", ch=" + i6 + ", forceApply=" + z2);
        if (gi.k.d(honeyBackground, HomeScreen.ApplicationLaunch.INSTANCE)) {
            LogTagBuildersKt.info(this, "ignore checking> HomeScreen.ApplicationLaunch");
            return;
        }
        gi.k.l(resources, "res");
        boolean zJ = j(i6, honeyBackground);
        HashMap map = this.f14136p;
        HashMap map2 = this.f14138r;
        boolean z9 = true;
        if (!zJ && !i(i6, honeyBackground) && !(!gi.k.c((Float) map2.get(Integer.valueOf(i6)), honeyBackground.getMaxY(resources, d())))) {
            if (gi.k.c((Float) map.get(Integer.valueOf(i6)), honeyBackground.getDimFactor(resources, d()))) {
                r rVar = (r) this.f14129i.get(Integer.valueOf(i6));
                if (rVar != null ? rVar.a() : false) {
                    z3 = true;
                } else {
                    z3 = false;
                }
            } else {
                z3 = true;
            }
            if (!z3) {
                z9 = false;
            }
        }
        if (z9 || z2) {
            boolean zJ2 = j(i6, honeyBackground);
            HashMap map3 = this.f14137q;
            if (zJ2) {
                LogTagBuildersKt.info(this, map3.get(Integer.valueOf(i6)) + " -> " + honeyBackground.getBlurFactor(d()));
                map3.put(Integer.valueOf(i6), Float.valueOf(honeyBackground.getBlurFactor(d())));
            }
            if (i(i6, honeyBackground)) {
                LogTagBuildersKt.info(this, map3.get(Integer.valueOf(i6)) + " -> +" + e(honeyBackground));
                map3.put(Integer.valueOf(i6), Float.valueOf(e(honeyBackground)));
            }
            map2.put(Integer.valueOf(i6), Float.valueOf(honeyBackground.getMaxY(resources, d())));
            map.put(Integer.valueOf(i6), Float.valueOf(honeyBackground.getDimFactor(resources, d())));
            c(i6);
        }
    }

    public final BackgroundUtils d() {
        BackgroundUtils backgroundUtils = this.backgroundUtils;
        if (backgroundUtils != null) {
            return backgroundUtils;
        }
        gi.k.Z("backgroundUtils");
        throw null;
    }

    public final float e(HoneyBackground honeyBackground) {
        return BackgroundUtils.DefaultImpls.useHomeUpBlurFactor$default(d(), null, 1, null) ? honeyBackground.getBlurFactor(d()) : honeyBackground.getCapturedBlurFactor();
    }

    public final Provider f() {
        Provider<o> provider = this.capturedBlurViewModel;
        if (provider != null) {
            return provider;
        }
        gi.k.Z("capturedBlurViewModel");
        throw null;
    }

    @Override // com.honeyspace.sdk.BackgroundManager
    public final void forceUpdateLastProperty(int i6, BackgroundManager.PropertyType propertyType, float f10) {
        gi.k.m(propertyType, "propertyType");
        LogTagBuildersKt.info(this, "forceUpdateLastProperty[ch=" + i6 + "]");
        int i10 = c.f14119a[propertyType.ordinal()];
        if (i10 == 1) {
            HashMap map = this.f14132l;
            LogTagBuildersKt.info(this, "wb: " + map.get(Integer.valueOf(i6)) + " -> " + f10);
            map.put(Integer.valueOf(i6), Float.valueOf(f10));
            return;
        }
        if (i10 != 2) {
            return;
        }
        HashMap map2 = this.f14131k;
        LogTagBuildersKt.info(this, "dim: " + map2.get(Integer.valueOf(i6)) + " -> " + f10);
        map2.put(Integer.valueOf(i6), Float.valueOf(f10));
    }

    @Override // com.honeyspace.sdk.BackgroundManager
    public final float getBlurFactor(HoneyState honeyState) {
        gi.k.m(honeyState, "state");
        return honeyState.getBlurFactor(d());
    }

    @Override // com.honeyspace.sdk.BackgroundManager
    public final Bitmap getCapturedBlurBitmap(Rect rect) {
        gi.k.m(rect, "rect");
        o oVar = (o) f().get();
        oVar.getClass();
        Rect rect2 = new Rect(rect.left / 5, rect.top / 5, rect.right / 5, rect.bottom / 5);
        Bitmap bitmap = (Bitmap) oVar.f14168p.get(Integer.valueOf(oVar.c()));
        if (bitmap == null) {
            return null;
        }
        if (bitmap.getWidth() < rect2.right || bitmap.getHeight() < rect2.bottom) {
            float width = bitmap.getWidth() / rect2.right;
            float height = bitmap.getHeight() / rect2.bottom;
            if (width > height) {
                width = height;
            }
            rect2 = new Rect((int) (rect2.left * width), (int) (rect2.top * width), (int) (rect2.right * width), (int) (rect2.bottom * width));
        }
        return Bitmap.createBitmap(bitmap, rect2.left, rect2.top, rect2.width(), rect2.height());
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f14128h;
    }

    public final boolean i(int i6, HoneyBackground honeyBackground) {
        return Rune.Companion.getSUPPORT_CAPTURED_BLUR() && !gi.k.c((Float) this.f14137q.get(Integer.valueOf(i6)), e(honeyBackground));
    }

    public final boolean j(int i6, HoneyBackground honeyBackground) {
        return (Rune.Companion.getSUPPORT_REALTIME_BLUR() && gi.k.c((Float) this.f14137q.get(Integer.valueOf(i6)), honeyBackground.getBlurFactor(d()))) ? false : true;
    }

    public final void k(int i6) {
        HashMap map = this.f14131k;
        Object obj = map.get(Integer.valueOf(i6));
        HashMap map2 = this.f14136p;
        Object obj2 = map2.get(Integer.valueOf(i6));
        HashMap map3 = this.f14132l;
        Object obj3 = map3.get(Integer.valueOf(i6));
        HashMap map4 = this.f14137q;
        LogTagBuildersKt.info(this, "updateLastDimAndBlur[ch=" + i6 + "]dim[" + obj + " -> " + obj2 + "] ,wBlur[" + obj3 + " -> " + map4.get(Integer.valueOf(i6)));
        map.put(Integer.valueOf(i6), Float.valueOf(g(map2, i6)));
        Float f10 = (Float) map4.get(Integer.valueOf(i6));
        if (f10 != null) {
            map3.put(Integer.valueOf(i6), f10);
        }
    }

    @Override // com.honeyspace.sdk.BackgroundManager
    public final void onConfigurationChanged(Resources resources, Context context) {
        Animation animation;
        s sVar;
        gi.k.m(resources, "res");
        gi.k.m(context, "context");
        LogTagBuildersKt.info(this, "onConfigurationChanged[context=" + context + "]");
        float fG = g(this.f14137q, context.hashCode());
        HoneyBackground honeyBackground = (HoneyBackground) this.f14134n.get(Integer.valueOf(context.hashCode()));
        if (honeyBackground != null && (sVar = (s) this.f14130j.get(Integer.valueOf(context.hashCode()))) != null) {
            float maxY = honeyBackground.getMaxY(resources, d());
            Trace.beginSection("WallpaperBlurView config");
            try {
                sVar.c();
                sVar.a(fG, maxY);
                LogTagBuildersKt.info(sVar, "onConfigurationChanged: blur = " + fG + ", maxY = " + maxY);
                Trace.endSection();
            } catch (Throwable th2) {
                Trace.endSection();
                throw th2;
            }
        }
        if (Rune.Companion.getSUPPORT_CAPTURED_BLUR()) {
            ((o) f().get()).o(true, true);
            ((o) f().get()).k();
        }
        ImageView imageView = this.f14139s;
        if (imageView == null || (animation = imageView.getAnimation()) == null) {
            return;
        }
        animation.cancel();
    }

    /* JADX WARN: Code duplicated, block: B:13:0x0021  */
    /* JADX WARN: Code duplicated, block: B:30:0x00a3  */
    /* JADX WARN: Instruction removed from duplicated block: B:13:0x0021, please report this as an issue */
    /* JADX WARN: Instruction removed from duplicated block: B:30:0x00a3, please report this as an issue */
    @Override // com.honeyspace.sdk.BackgroundManager
    public final void setProgress(Resources resources, HoneyBackground honeyBackground, float f10, int i6, boolean z2) {
        float fComp;
        float fG;
        s sVar;
        gi.k.m(resources, "res");
        gi.k.m(honeyBackground, "honeyBackground");
        if (f10 == 0.0f) {
            LogTagBuildersKt.info(this, "setProgress: " + honeyBackground + ", p=" + f10 + ", ch=" + i6 + ", open=" + z2);
        } else {
            if (f10 == 1.0f) {
                LogTagBuildersKt.info(this, "setProgress: " + honeyBackground + ", p=" + f10 + ", ch=" + i6 + ", open=" + z2);
            }
        }
        float dimFactor = honeyBackground.getDimFactor(resources, d());
        Integer numValueOf = Integer.valueOf(i6);
        HashMap map = this.f14136p;
        HashMap map2 = this.f14131k;
        if (z2) {
            fComp = f10 * dimFactor;
            fG = g(map2, i6) * ExtensionFloat.INSTANCE.comp(f10);
        } else {
            fComp = ExtensionFloat.INSTANCE.comp(f10) * dimFactor;
            fG = g(map2, i6) * f10;
        }
        map.put(numValueOf, Float.valueOf(fG + fComp));
        r rVar = (r) this.f14129i.get(Integer.valueOf(i6));
        if (rVar != null) {
            rVar.setAlphaProgress(g(map, i6));
        }
        if (f10 == 0.0f) {
            LogTagBuildersKt.info(this, "setProgressToScrimView[ch=" + i6 + "]: progress = " + f10 + ", dim = " + dimFactor + ", currentDimAlpha=" + map);
        } else {
            if (f10 == 1.0f) {
                LogTagBuildersKt.info(this, "setProgressToScrimView[ch=" + i6 + "]: progress = " + f10 + ", dim = " + dimFactor + ", currentDimAlpha=" + map);
            }
        }
        Rune.Companion companion = Rune.Companion;
        boolean support_realtime_blur = companion.getSUPPORT_REALTIME_BLUR();
        HashMap map3 = this.f14132l;
        HashMap map4 = this.f14137q;
        if (support_realtime_blur) {
            map4.put(Integer.valueOf(i6), Float.valueOf(h(f10, honeyBackground.getBlurFactor(d()), g(map3, i6), z2)));
            Integer numValueOf2 = Integer.valueOf(i6);
            HashMap map5 = this.f14138r;
            map5.put(numValueOf2, Float.valueOf(h(f10, honeyBackground.getMaxY(resources, d()), g(this.f14133m, i6), z2)));
            Float f11 = (Float) map4.get(Integer.valueOf(i6));
            if (f11 != null && (sVar = (s) this.f14130j.get(Integer.valueOf(i6))) != null) {
                sVar.a(f11.floatValue(), g(map5, i6));
            }
        }
        if (companion.getSUPPORT_CAPTURED_BLUR()) {
            map4.put(Integer.valueOf(i6), Float.valueOf(h(f10, e(honeyBackground), g(map3, i6), z2)));
            Float f12 = (Float) map4.get(Integer.valueOf(i6));
            if (f12 != null) {
                ((o) f().get()).m(f12.floatValue(), i6);
            }
        }
        if (!(f10 == 0.0f)) {
            if (!(f10 == 1.0f)) {
                return;
            }
        }
        LogTagBuildersKt.info(this, "setProgressToBlurView[ch=" + i6 + ", st =  " + honeyBackground + ", progress = " + f10 + ", wb= " + map4.get(Integer.valueOf(i6)) + "]");
    }

    @Override // com.honeyspace.sdk.BackgroundManager
    public final void updateEffectByReduceTransparency() {
        for (Map.Entry entry : this.f14134n.entrySet()) {
            HashMap map = this.f14138r;
            Object key = entry.getKey();
            HoneyBackground honeyBackground = (HoneyBackground) entry.getValue();
            Context context = this.f14127e;
            Resources resources = context.getResources();
            gi.k.l(resources, "appContext.resources");
            map.put(key, Float.valueOf(honeyBackground.getMaxY(resources, d())));
            HashMap map2 = this.f14136p;
            Object key2 = entry.getKey();
            HoneyBackground honeyBackground2 = (HoneyBackground) entry.getValue();
            Resources resources2 = context.getResources();
            gi.k.l(resources2, "appContext.resources");
            map2.put(key2, Float.valueOf(honeyBackground2.getDimFactor(resources2, d())));
            c(((Number) entry.getKey()).intValue());
        }
    }

    @Override // com.honeyspace.sdk.BackgroundManager
    public final void updateLastBackgroundEffect(int i6) {
        LogTagBuildersKt.info(this, "updateBackgroundEffect[ch=" + i6 + "]");
        k(i6);
        HashMap map = this.f14133m;
        Object obj = map.get(Integer.valueOf(i6));
        HashMap map2 = this.f14138r;
        LogTagBuildersKt.info(this, "mY[" + obj + " -> " + map2.get(Integer.valueOf(i6)) + "]");
        map.put(Integer.valueOf(i6), Float.valueOf(g(map2, i6)));
    }

    @Override // com.honeyspace.sdk.BackgroundManager
    public final void updateProperties(int i6, HoneyBackground honeyBackground, boolean z2, boolean z3) {
        Context context;
        gi.k.m(honeyBackground, "honeyBackground");
        LogTagBuildersKt.info(this, "updateProperties[ch=" + i6 + "], " + honeyBackground + ", " + z2);
        StringBuilder sb2 = new StringBuilder("updateDimColor[ch=");
        sb2.append(i6);
        sb2.append("]");
        LogTagBuildersKt.info(this, sb2.toString());
        boolean needToUpdateDimColor = honeyBackground.getNeedToUpdateDimColor();
        HashMap map = this.f14129i;
        if (needToUpdateDimColor) {
            LogTagBuildersKt.info(this, "updated the scrimView's end color : " + honeyBackground);
            r rVar = (r) map.get(Integer.valueOf(i6));
            if (rVar != null) {
                rVar.setEndColor(honeyBackground);
            }
        }
        k(i6);
        r rVar2 = (r) map.get(Integer.valueOf(i6));
        Resources resources = (rVar2 == null || (context = rVar2.getContext()) == null) ? null : context.getResources();
        HashMap map2 = this.f14138r;
        if ((g(map2, i6) == -1.0f) && resources != null) {
            map2.put(Integer.valueOf(i6), Float.valueOf(honeyBackground.getMaxY(resources, d())));
        }
        this.f14133m.put(Integer.valueOf(i6), Float.valueOf(g(map2, i6)));
        if (z2) {
            HashMap map3 = this.f14134n;
            LogTagBuildersKt.info(this, "updateLastState[" + i6 + "]: " + map3.get(Integer.valueOf(i6)) + " -> " + honeyBackground);
            map3.put(Integer.valueOf(i6), honeyBackground);
        }
        if (Rune.Companion.getSUPPORT_CAPTURED_BLUR()) {
            ((o) f().get()).o(false, z3);
        }
    }

    @Override // com.honeyspace.sdk.BackgroundManager
    public final boolean useHomeUpDimOrBlurFactor() {
        return d().useHomeUpDimFactor() || BackgroundUtils.DefaultImpls.useHomeUpBlurFactor$default(d(), null, 1, null);
    }

    @Override // com.honeyspace.sdk.BackgroundManager
    public final void wallpaperShowAndFadeout(Context context, Bitmap bitmap) {
        gi.k.m(context, "context");
        gi.k.m(bitmap, "wallpaper");
        LogTagBuildersKt.info(this, "wallpaperShowAndFadeout, context: " + context);
        ImageView imageView = this.f14139s;
        if (imageView != null) {
            s sVar = (s) this.f14130j.get(Integer.valueOf(context.hashCode()));
            if (sVar != null) {
                imageView.semSetBlurInfo(sVar.b(g(this.f14137q, context.hashCode())).setBitmap(bitmap).build());
            }
            imageView.setVisibility(0);
            imageView.setAlpha(1.0f);
            imageView.animate().alpha(0.0f).setDuration(600L).withEndAction(new f.e(14, this, imageView)).start();
        }
    }
}
