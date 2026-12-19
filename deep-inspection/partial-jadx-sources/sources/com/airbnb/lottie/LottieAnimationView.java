package com.airbnb.lottie;

import a4.a;
import a4.a0;
import a4.b;
import a4.b0;
import a4.d;
import a4.d0;
import a4.e;
import a4.e0;
import a4.f0;
import a4.g;
import a4.g0;
import a4.h;
import a4.h0;
import a4.i;
import a4.i0;
import a4.j;
import a4.k;
import a4.o;
import a4.w;
import a4.x;
import a4.z;
import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.Bitmap;
import android.graphics.drawable.Drawable;
import android.os.Parcelable;
import android.provider.Settings;
import android.text.TextUtils;
import android.util.AttributeSet;
import android.widget.ImageView;
import androidx.appcompat.widget.AppCompatImageView;
import com.airbnb.lottie.LottieAnimationView;
import com.sec.android.app.launcher.R;
import java.io.ByteArrayInputStream;
import java.io.InterruptedIOException;
import java.lang.ref.WeakReference;
import java.net.ProtocolException;
import java.net.SocketException;
import java.net.UnknownHostException;
import java.net.UnknownServiceException;
import java.nio.channels.ClosedChannelException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.concurrent.Callable;
import javax.net.ssl.SSLException;
import m4.c;
import m4.f;

/* JADX INFO: loaded from: classes.dex */
public class LottieAnimationView extends AppCompatImageView {

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public static final e f4723x = new z() { // from class: a4.e
        @Override // a4.z
        public final void onResult(Object obj) {
            Throwable th2 = (Throwable) obj;
            e eVar = LottieAnimationView.f4723x;
            m4.f fVar = m4.g.f17430a;
            if (!((th2 instanceof SocketException) || (th2 instanceof ClosedChannelException) || (th2 instanceof InterruptedIOException) || (th2 instanceof ProtocolException) || (th2 instanceof SSLException) || (th2 instanceof UnknownHostException) || (th2 instanceof UnknownServiceException))) {
                throw new IllegalStateException("Unable to parse composition", th2);
            }
            m4.b.c("Unable to load composition.", th2);
        }
    };

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final d f4724j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final g f4725k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public z f4726l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public int f4727m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final x f4728n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public String f4729o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public int f4730p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public boolean f4731q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public boolean f4732r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public boolean f4733s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final HashSet f4734t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public final HashSet f4735u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public d0 f4736v;
    public j w;

    public LottieAnimationView(Context context, AttributeSet attributeSet) {
        String string;
        super(context, attributeSet);
        this.f4724j = new d(this);
        this.f4725k = new g(this);
        this.f4727m = 0;
        x xVar = new x();
        this.f4728n = xVar;
        this.f4731q = false;
        this.f4732r = false;
        this.f4733s = true;
        this.f4734t = new HashSet();
        this.f4735u = new HashSet();
        TypedArray typedArrayObtainStyledAttributes = getContext().obtainStyledAttributes(attributeSet, f0.f64a, R.attr.lottieAnimationViewStyle, 0);
        this.f4733s = typedArrayObtainStyledAttributes.getBoolean(1, true);
        boolean zHasValue = typedArrayObtainStyledAttributes.hasValue(11);
        boolean zHasValue2 = typedArrayObtainStyledAttributes.hasValue(6);
        boolean zHasValue3 = typedArrayObtainStyledAttributes.hasValue(16);
        if (zHasValue && zHasValue2) {
            throw new IllegalArgumentException("lottie_rawRes and lottie_fileName cannot be used at the same time. Please use only one at once.");
        }
        if (zHasValue) {
            int resourceId = typedArrayObtainStyledAttributes.getResourceId(11, 0);
            if (resourceId != 0) {
                setAnimation(resourceId);
            }
        } else if (zHasValue2) {
            String string2 = typedArrayObtainStyledAttributes.getString(6);
            if (string2 != null) {
                setAnimation(string2);
            }
        } else if (zHasValue3 && (string = typedArrayObtainStyledAttributes.getString(16)) != null) {
            setAnimationFromUrl(string);
        }
        setFallbackResource(typedArrayObtainStyledAttributes.getResourceId(5, 0));
        if (typedArrayObtainStyledAttributes.getBoolean(0, false)) {
            this.f4732r = true;
        }
        if (typedArrayObtainStyledAttributes.getBoolean(9, false)) {
            xVar.f134h.setRepeatCount(-1);
        }
        if (typedArrayObtainStyledAttributes.hasValue(14)) {
            setRepeatMode(typedArrayObtainStyledAttributes.getInt(14, 1));
        }
        if (typedArrayObtainStyledAttributes.hasValue(13)) {
            setRepeatCount(typedArrayObtainStyledAttributes.getInt(13, -1));
        }
        if (typedArrayObtainStyledAttributes.hasValue(15)) {
            setSpeed(typedArrayObtainStyledAttributes.getFloat(15, 1.0f));
        }
        if (typedArrayObtainStyledAttributes.hasValue(2)) {
            setClipToCompositionBounds(typedArrayObtainStyledAttributes.getBoolean(2, true));
        }
        setImageAssetsFolder(typedArrayObtainStyledAttributes.getString(8));
        setProgress(typedArrayObtainStyledAttributes.getFloat(10, 0.0f));
        boolean z2 = typedArrayObtainStyledAttributes.getBoolean(4, false);
        if (xVar.f142p != z2) {
            xVar.f142p = z2;
            if (xVar.f133e != null) {
                xVar.c();
            }
        }
        if (typedArrayObtainStyledAttributes.hasValue(3)) {
            xVar.a(new f4.e("**"), a0.K, new fe.g(new h0(n0.g.c(getContext(), typedArrayObtainStyledAttributes.getResourceId(3, -1)).getDefaultColor())));
        }
        if (typedArrayObtainStyledAttributes.hasValue(12)) {
            int i6 = typedArrayObtainStyledAttributes.getInt(12, 0);
            setRenderMode(g0.values()[i6 >= g0.values().length ? 0 : i6]);
        }
        setIgnoreDisabledSystemAnimations(typedArrayObtainStyledAttributes.getBoolean(7, false));
        typedArrayObtainStyledAttributes.recycle();
        Context context2 = getContext();
        f fVar = m4.g.f17430a;
        xVar.f135i = Boolean.valueOf(Settings.Global.getFloat(context2.getContentResolver(), "animator_duration_scale", 1.0f) != 0.0f).booleanValue();
    }

    private void setCompositionTask(d0 d0Var) {
        Throwable th2;
        Object obj;
        this.f4734t.add(i.SET_ANIMATION);
        this.w = null;
        this.f4728n.d();
        a();
        d dVar = this.f4724j;
        synchronized (d0Var) {
            b0 b0Var = d0Var.f57d;
            if (b0Var != null && (obj = b0Var.f47a) != null) {
                dVar.onResult(obj);
            }
            d0Var.f54a.add(dVar);
        }
        g gVar = this.f4725k;
        synchronized (d0Var) {
            b0 b0Var2 = d0Var.f57d;
            if (b0Var2 != null && (th2 = b0Var2.f48b) != null) {
                gVar.onResult(th2);
            }
            d0Var.f55b.add(gVar);
        }
        this.f4736v = d0Var;
    }

    public final void a() {
        d0 d0Var = this.f4736v;
        if (d0Var != null) {
            d dVar = this.f4724j;
            synchronized (d0Var) {
                d0Var.f54a.remove(dVar);
            }
            d0 d0Var2 = this.f4736v;
            g gVar = this.f4725k;
            synchronized (d0Var2) {
                d0Var2.f55b.remove(gVar);
            }
        }
    }

    public boolean getClipToCompositionBounds() {
        return this.f4728n.f144r;
    }

    public j getComposition() {
        return this.w;
    }

    public long getDuration() {
        j jVar = this.w;
        if (jVar != null) {
            return (long) jVar.b();
        }
        return 0L;
    }

    public int getFrame() {
        return (int) this.f4728n.f134h.f17421l;
    }

    public String getImageAssetsFolder() {
        return this.f4728n.f140n;
    }

    public boolean getMaintainOriginalImageBounds() {
        return this.f4728n.f143q;
    }

    public float getMaxFrame() {
        return this.f4728n.f134h.c();
    }

    public float getMinFrame() {
        return this.f4728n.f134h.d();
    }

    public e0 getPerformanceTracker() {
        j jVar = this.f4728n.f133e;
        if (jVar != null) {
            return jVar.f84a;
        }
        return null;
    }

    public float getProgress() {
        c cVar = this.f4728n.f134h;
        j jVar = cVar.f17425p;
        if (jVar == null) {
            return 0.0f;
        }
        float f10 = cVar.f17421l;
        float f11 = jVar.f94k;
        return (f10 - f11) / (jVar.f95l - f11);
    }

    public g0 getRenderMode() {
        return this.f4728n.f150y ? g0.SOFTWARE : g0.HARDWARE;
    }

    public int getRepeatCount() {
        return this.f4728n.f134h.getRepeatCount();
    }

    public int getRepeatMode() {
        return this.f4728n.f134h.getRepeatMode();
    }

    public float getSpeed() {
        return this.f4728n.f134h.f17418i;
    }

    @Override // android.view.View
    public final void invalidate() {
        super.invalidate();
        Drawable drawable = getDrawable();
        if (drawable instanceof x) {
            boolean z2 = ((x) drawable).f150y;
            g0 g0Var = g0.SOFTWARE;
            if ((z2 ? g0Var : g0.HARDWARE) == g0Var) {
                this.f4728n.invalidateSelf();
            }
        }
    }

    @Override // android.widget.ImageView, android.view.View, android.graphics.drawable.Drawable.Callback
    public final void invalidateDrawable(Drawable drawable) {
        Drawable drawable2 = getDrawable();
        x xVar = this.f4728n;
        if (drawable2 == xVar) {
            super.invalidateDrawable(xVar);
        } else {
            super.invalidateDrawable(drawable);
        }
    }

    @Override // android.widget.ImageView, android.view.View
    public final void onAttachedToWindow() {
        super.onAttachedToWindow();
        if (isInEditMode() || !this.f4732r) {
            return;
        }
        this.f4728n.i();
    }

    @Override // android.view.View
    public final void onRestoreInstanceState(Parcelable parcelable) {
        int i6;
        if (!(parcelable instanceof h)) {
            super.onRestoreInstanceState(parcelable);
            return;
        }
        h hVar = (h) parcelable;
        super.onRestoreInstanceState(hVar.getSuperState());
        this.f4729o = hVar.f70e;
        HashSet hashSet = this.f4734t;
        i iVar = i.SET_ANIMATION;
        if (!hashSet.contains(iVar) && !TextUtils.isEmpty(this.f4729o)) {
            setAnimation(this.f4729o);
        }
        this.f4730p = hVar.f71h;
        if (!hashSet.contains(iVar) && (i6 = this.f4730p) != 0) {
            setAnimation(i6);
        }
        if (!hashSet.contains(i.SET_PROGRESS)) {
            setProgress(hVar.f72i);
        }
        i iVar2 = i.PLAY_OPTION;
        if (!hashSet.contains(iVar2) && hVar.f73j) {
            hashSet.add(iVar2);
            this.f4728n.i();
        }
        if (!hashSet.contains(i.SET_IMAGE_ASSETS)) {
            setImageAssetsFolder(hVar.f74k);
        }
        if (!hashSet.contains(i.SET_REPEAT_MODE)) {
            setRepeatMode(hVar.f75l);
        }
        if (hashSet.contains(i.SET_REPEAT_COUNT)) {
            return;
        }
        setRepeatCount(hVar.f76m);
    }

    @Override // android.view.View
    public final Parcelable onSaveInstanceState() {
        float f10;
        boolean z2;
        h hVar = new h(super.onSaveInstanceState());
        hVar.f70e = this.f4729o;
        hVar.f71h = this.f4730p;
        x xVar = this.f4728n;
        c cVar = xVar.f134h;
        j jVar = cVar.f17425p;
        if (jVar == null) {
            f10 = 0.0f;
        } else {
            float f11 = cVar.f17421l;
            float f12 = jVar.f94k;
            f10 = (f11 - f12) / (jVar.f95l - f12);
        }
        hVar.f72i = f10;
        boolean zIsVisible = xVar.isVisible();
        c cVar2 = xVar.f134h;
        if (zIsVisible) {
            z2 = cVar2.f17426q;
        } else {
            int i6 = xVar.M;
            z2 = i6 == 2 || i6 == 3;
        }
        hVar.f73j = z2;
        hVar.f74k = xVar.f140n;
        hVar.f75l = cVar2.getRepeatMode();
        hVar.f76m = cVar2.getRepeatCount();
        return hVar;
    }

    public void setAnimation(final int i6) {
        d0 d0VarA;
        d0 d0Var;
        this.f4730p = i6;
        final String str = null;
        this.f4729o = null;
        if (isInEditMode()) {
            d0Var = new d0(new Callable() { // from class: a4.c
                @Override // java.util.concurrent.Callable
                public final Object call() {
                    LottieAnimationView lottieAnimationView = this.f49a;
                    boolean z2 = lottieAnimationView.f4733s;
                    int i10 = i6;
                    if (!z2) {
                        return o.e(lottieAnimationView.getContext(), i10, null);
                    }
                    Context context = lottieAnimationView.getContext();
                    return o.e(context, i10, o.h(context, i10));
                }
            }, true);
        } else {
            if (this.f4733s) {
                Context context = getContext();
                final String strH = o.h(context, i6);
                final WeakReference weakReference = new WeakReference(context);
                final Context applicationContext = context.getApplicationContext();
                d0VarA = o.a(strH, new Callable() { // from class: a4.n
                    @Override // java.util.concurrent.Callable
                    public final Object call() {
                        Context context2 = (Context) weakReference.get();
                        if (context2 == null) {
                            context2 = applicationContext;
                        }
                        return o.e(context2, i6, strH);
                    }
                });
            } else {
                Context context2 = getContext();
                HashMap map = o.f111a;
                final WeakReference weakReference2 = new WeakReference(context2);
                final Context applicationContext2 = context2.getApplicationContext();
                d0VarA = o.a(null, new Callable() { // from class: a4.n
                    @Override // java.util.concurrent.Callable
                    public final Object call() {
                        Context context3 = (Context) weakReference2.get();
                        if (context3 == null) {
                            context3 = applicationContext2;
                        }
                        return o.e(context3, i6, str);
                    }
                });
            }
            d0Var = d0VarA;
        }
        setCompositionTask(d0Var);
    }

    @Deprecated
    public void setAnimationFromJson(String str) {
        setCompositionTask(o.a(null, new a4.f(1, new ByteArrayInputStream(str.getBytes()), null)));
    }

    public void setAnimationFromUrl(String str) {
        d0 d0VarA;
        int i6 = 0;
        if (this.f4733s) {
            Context context = getContext();
            HashMap map = o.f111a;
            String strQ = android.support.v4.media.e.q("url_", str);
            d0VarA = o.a(strQ, new k(context, str, strQ, i6));
        } else {
            d0VarA = o.a(null, new k(getContext(), str, null, i6));
        }
        setCompositionTask(d0VarA);
    }

    public void setApplyingOpacityToLayersEnabled(boolean z2) {
        this.f4728n.w = z2;
    }

    public void setCacheComposition(boolean z2) {
        this.f4733s = z2;
    }

    public void setClipToCompositionBounds(boolean z2) {
        x xVar = this.f4728n;
        if (z2 != xVar.f144r) {
            xVar.f144r = z2;
            i4.c cVar = xVar.f145s;
            if (cVar != null) {
                cVar.H = z2;
            }
            xVar.invalidateSelf();
        }
    }

    public void setComposition(j jVar) {
        x xVar = this.f4728n;
        xVar.setCallback(this);
        this.w = jVar;
        boolean z2 = true;
        this.f4731q = true;
        j jVar2 = xVar.f133e;
        c cVar = xVar.f134h;
        if (jVar2 == jVar) {
            z2 = false;
        } else {
            xVar.L = true;
            xVar.d();
            xVar.f133e = jVar;
            xVar.c();
            boolean z3 = cVar.f17425p == null;
            cVar.f17425p = jVar;
            if (z3) {
                cVar.q(Math.max(cVar.f17423n, jVar.f94k), Math.min(cVar.f17424o, jVar.f95l));
            } else {
                cVar.q((int) jVar.f94k, (int) jVar.f95l);
            }
            float f10 = cVar.f17421l;
            cVar.f17421l = 0.0f;
            cVar.o((int) f10);
            cVar.h();
            xVar.t(cVar.getAnimatedFraction());
            ArrayList arrayList = xVar.f138l;
            Iterator it = new ArrayList(arrayList).iterator();
            while (it.hasNext()) {
                w wVar = (w) it.next();
                if (wVar != null) {
                    wVar.run();
                }
                it.remove();
            }
            arrayList.clear();
            jVar.f84a.f58a = xVar.f147u;
            xVar.e();
            Drawable.Callback callback = xVar.getCallback();
            if (callback instanceof ImageView) {
                ImageView imageView = (ImageView) callback;
                imageView.setImageDrawable(null);
                imageView.setImageDrawable(xVar);
            }
        }
        this.f4731q = false;
        if (getDrawable() != xVar || z2) {
            if (!z2) {
                boolean z9 = cVar != null ? cVar.f17426q : false;
                setImageDrawable(null);
                setImageDrawable(xVar);
                if (z9) {
                    xVar.k();
                }
            }
            onVisibilityChanged(this, getVisibility());
            requestLayout();
            Iterator it2 = this.f4735u.iterator();
            if (it2.hasNext()) {
                android.support.v4.media.e.w(it2.next());
                throw null;
            }
        }
    }

    public void setFailureListener(z zVar) {
        this.f4726l = zVar;
    }

    public void setFallbackResource(int i6) {
        this.f4727m = i6;
    }

    public void setFontAssetDelegate(a aVar) {
        y1.a aVar2 = this.f4728n.f141o;
        if (aVar2 != null) {
            aVar2.f25914e = aVar;
        }
    }

    public void setFrame(int i6) {
        this.f4728n.l(i6);
    }

    public void setIgnoreDisabledSystemAnimations(boolean z2) {
        this.f4728n.f136j = z2;
    }

    public void setImageAssetDelegate(b bVar) {
        e4.a aVar = this.f4728n.f139m;
    }

    public void setImageAssetsFolder(String str) {
        this.f4728n.f140n = str;
    }

    @Override // androidx.appcompat.widget.AppCompatImageView, android.widget.ImageView
    public void setImageBitmap(Bitmap bitmap) {
        a();
        super.setImageBitmap(bitmap);
    }

    @Override // androidx.appcompat.widget.AppCompatImageView, android.widget.ImageView
    public void setImageDrawable(Drawable drawable) {
        a();
        super.setImageDrawable(drawable);
    }

    @Override // androidx.appcompat.widget.AppCompatImageView, android.widget.ImageView
    public void setImageResource(int i6) {
        a();
        super.setImageResource(i6);
    }

    public void setMaintainOriginalImageBounds(boolean z2) {
        this.f4728n.f143q = z2;
    }

    public void setMaxFrame(int i6) {
        this.f4728n.m(i6);
    }

    public void setMaxProgress(float f10) {
        this.f4728n.o(f10);
    }

    public void setMinAndMaxFrame(String str) {
        this.f4728n.p(str);
    }

    public void setMinFrame(int i6) {
        this.f4728n.q(i6);
    }

    public void setMinProgress(float f10) {
        this.f4728n.s(f10);
    }

    public void setOutlineMasksAndMattes(boolean z2) {
        x xVar = this.f4728n;
        if (xVar.f148v == z2) {
            return;
        }
        xVar.f148v = z2;
        i4.c cVar = xVar.f145s;
        if (cVar != null) {
            cVar.r(z2);
        }
    }

    public void setPerformanceTrackingEnabled(boolean z2) {
        x xVar = this.f4728n;
        xVar.f147u = z2;
        j jVar = xVar.f133e;
        if (jVar != null) {
            jVar.f84a.f58a = z2;
        }
    }

    public void setProgress(float f10) {
        this.f4734t.add(i.SET_PROGRESS);
        this.f4728n.t(f10);
    }

    public void setRenderMode(g0 g0Var) {
        x xVar = this.f4728n;
        xVar.f149x = g0Var;
        xVar.e();
    }

    public void setRepeatCount(int i6) {
        this.f4734t.add(i.SET_REPEAT_COUNT);
        this.f4728n.f134h.setRepeatCount(i6);
    }

    public void setRepeatMode(int i6) {
        this.f4734t.add(i.SET_REPEAT_MODE);
        this.f4728n.f134h.setRepeatMode(i6);
    }

    public void setSafeMode(boolean z2) {
        this.f4728n.f137k = z2;
    }

    public void setSpeed(float f10) {
        this.f4728n.f134h.f17418i = f10;
    }

    public void setTextDelegate(i0 i0Var) {
        this.f4728n.getClass();
    }

    /* JADX WARN: Code duplicated, block: B:12:0x0019  */
    /* JADX WARN: Code duplicated, block: B:18:0x0027  */
    /* JADX WARN: Code duplicated, block: B:20:0x002b  */
    @Override // android.view.View
    public final void unscheduleDrawable(Drawable drawable) {
        x xVar;
        c cVar;
        x xVar2;
        boolean z2 = this.f4731q;
        if (!z2 && drawable == (xVar2 = this.f4728n)) {
            c cVar2 = xVar2.f134h;
            if (cVar2 == null ? false : cVar2.f17426q) {
                this.f4732r = false;
                xVar2.h();
            } else if (!z2) {
                xVar = (x) drawable;
                cVar = xVar.f134h;
                if (cVar != null ? cVar.f17426q : false) {
                    xVar.h();
                }
            }
        } else if (!z2 && (drawable instanceof x)) {
            xVar = (x) drawable;
            cVar = xVar.f134h;
            if (cVar != null ? cVar.f17426q : false) {
                xVar.h();
            }
        }
        super.unscheduleDrawable(drawable);
    }

    public void setMaxFrame(String str) {
        this.f4728n.n(str);
    }

    public void setMinFrame(String str) {
        this.f4728n.r(str);
    }

    public void setAnimation(String str) {
        d0 d0VarA;
        d0 d0Var;
        this.f4729o = str;
        this.f4730p = 0;
        int i6 = 1;
        if (isInEditMode()) {
            d0Var = new d0(new a4.f(0, this, str), true);
        } else {
            if (this.f4733s) {
                Context context = getContext();
                HashMap map = o.f111a;
                String strQ = android.support.v4.media.e.q("asset_", str);
                d0VarA = o.a(strQ, new k(context.getApplicationContext(), str, strQ, i6));
            } else {
                Context context2 = getContext();
                HashMap map2 = o.f111a;
                d0VarA = o.a(null, new k(context2.getApplicationContext(), str, null, i6));
            }
            d0Var = d0VarA;
        }
        setCompositionTask(d0Var);
    }
}
