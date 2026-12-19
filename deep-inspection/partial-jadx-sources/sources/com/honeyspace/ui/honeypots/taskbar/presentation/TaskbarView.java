package com.honeyspace.ui.honeypots.taskbar.presentation;

import android.content.Context;
import android.graphics.Point;
import android.util.AttributeSet;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewConfiguration;
import android.widget.LinearLayout;
import com.honeyspace.common.Rune;
import com.honeyspace.common.di.SingletonEntryPoint;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.common.utils.ContextExtensionKt;
import com.honeyspace.common.utils.HoneySpaceUtility;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.sdk.HoneySystemController;
import com.honeyspace.sdk.quickoption.QuickOptionUtil;
import dagger.hilt.EntryPoints;
import gi.k;
import i4.e;
import java.util.Iterator;
import k9.a;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.Job;
import kotlinx.coroutines.flow.MutableStateFlow;
import kotlinx.coroutines.flow.StateFlow;
import mm.j;
import um.c;
import vd.d;
import xd.h1;
import xd.j1;

/* JADX INFO: loaded from: classes2.dex */
public final class TaskbarView extends LinearLayout implements LogTag {

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public static final /* synthetic */ int f7227u = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String f7228e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public StateFlow f7229h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public boolean f7230i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public d f7231j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final Point f7232k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public float f7233l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public float f7234m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public boolean f7235n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public QuickOptionUtil f7236o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public c f7237p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public c f7238q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public float f7239r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final j f7240s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public Job f7241t;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public TaskbarView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        k.m(context, "context");
        this.f7228e = "TaskbarView";
        this.f7232k = new Point(0, 0);
        this.f7235n = true;
        this.f7239r = ViewConfiguration.get(context).getScaledTouchSlop() + 60;
        this.f7240s = e.n(context, 28);
    }

    private final float getMaxTransY() {
        MutableStateFlow mutableStateFlowV;
        d dVar = this.f7231j;
        if (dVar == null || (mutableStateFlowV = dVar.v()) == null) {
            return 1.0f;
        }
        float fFloatValue = ((Number) mutableStateFlowV.getValue()).floatValue() * 1.3f;
        d dVar2 = this.f7231j;
        return fFloatValue + (dVar2 != null ? dVar2.f24525t : 0.0f);
    }

    private final SALogging getSaLogging() {
        return (SALogging) this.f7240s.getValue();
    }

    private final HoneySystemController getSystemController() {
        Context context = getContext();
        k.l(context, "context");
        return HoneySpaceUtility.DefaultImpls.getHoneySystemController$default(((SingletonEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(context), SingletonEntryPoint.class)).getHoneySpaceUtility(), 0, 1, null);
    }

    public final void a(boolean z2, float f10, boolean z3) {
        LogTagBuildersKt.info(this, "animateFloatingStyle() show = [" + this.f7230i + " -> " + z2 + "] force = " + z3);
        if (this.f7230i != z2 || z3) {
            BuildersKt__Builders_commonKt.launch$default(ViewExtensionKt.getViewScope(this), null, null, new h1(this, f10, z2, null), 3, null);
        }
    }

    public final boolean c(MotionEvent motionEvent) {
        k.m(motionEvent, "event");
        int action = motionEvent.getAction();
        Point point = this.f7232k;
        if (action == 0) {
            this.f7234m = 0.0f;
            point.x = (int) motionEvent.getRawX();
            point.y = (int) motionEvent.getRawY();
            this.f7233l = getTranslationY();
            this.f7235n = true;
            setTag(Boolean.TRUE);
        } else {
            if (action == 1) {
                if (getTranslationY() == 0.0f) {
                    a(false, 0.0f, false);
                    return false;
                }
                if (!this.f7235n) {
                    return false;
                }
                boolean z2 = !this.f7230i ? this.f7234m <= ((float) 80) : (-this.f7234m) >= 20.0f;
                SALogging saLogging = getSaLogging();
                Context context = getContext();
                k.l(context, "context");
                SALogging.insertEventLog$default(saLogging, context, "900", z2 ? SALogging.Constants.Event.SHOW_FLOATING_TASKBAR : SALogging.Constants.Event.HIDE_FLOATING_TASKBAR, 0L, null, null, 56, null);
                boolean z3 = this.f7230i && !z2;
                a(z2, (this.f7233l - this.f7234m) / getMaxTransY(), true);
                this.f7235n = false;
                setTag(Boolean.FALSE);
                return z3;
            }
            if (action != 2) {
                if (action == 3) {
                    if (!this.f7235n) {
                        return false;
                    }
                    boolean z9 = this.f7230i;
                    a(Math.abs(this.f7234m) >= this.f7239r, (this.f7233l - this.f7234m) / getMaxTransY(), true);
                    this.f7235n = false;
                    setTag(Boolean.FALSE);
                    return z9;
                }
                if (action == 4) {
                    a(false, 0.0f, false);
                }
            } else {
                if (!this.f7235n) {
                    return false;
                }
                float rawY = (point.y - motionEvent.getRawY()) + (this.f7230i ? 0 : 60);
                this.f7234m = rawY;
                if (Math.abs(rawY) < this.f7239r) {
                    return false;
                }
                setTranslationY(this.f7233l - this.f7234m);
                c cVar = this.f7238q;
                if (cVar != null) {
                    cVar.invoke(Float.valueOf((point.y - motionEvent.getRawY()) / getMeasuredHeight()));
                }
            }
        }
        return false;
    }

    @Override // android.view.ViewGroup, android.view.View
    public final boolean dispatchTouchEvent(MotionEvent motionEvent) {
        QuickOptionUtil quickOptionUtil = this.f7236o;
        if (quickOptionUtil == null) {
            k.Z("quickOptionUtil");
            throw null;
        }
        if (quickOptionUtil.handleTouchEvent(motionEvent, false)) {
            return false;
        }
        return super.dispatchTouchEvent(motionEvent);
    }

    public final StateFlow<Boolean> getFloating() {
        return this.f7229h;
    }

    public final float getFloatingTaskbarTouchSlop() {
        return this.f7239r;
    }

    public final Job getFloatingTimeoutJob() {
        return this.f7241t;
    }

    public final c getGestureProgress() {
        return this.f7238q;
    }

    public final d getLayoutInfo() {
        return this.f7231j;
    }

    @Override // android.view.View, com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.f7228e;
    }

    public final c getVisibilityChanged() {
        return this.f7237p;
    }

    @Override // android.view.ViewGroup
    public final boolean onInterceptTouchEvent(MotionEvent motionEvent) {
        StateFlow stateFlow = this.f7229h;
        if (stateFlow != null) {
            if (!((Boolean) stateFlow.getValue()).booleanValue()) {
                stateFlow = null;
            }
            if (stateFlow != null && motionEvent != null) {
                return c(motionEvent);
            }
        }
        return super.onInterceptTouchEvent(motionEvent);
    }

    @Override // android.view.View
    public void setEnabled(boolean z2) {
        super.setEnabled(z2);
        Iterator it = a.B(this).iterator();
        while (it.hasNext()) {
            ((View) it.next()).setEnabled(z2);
        }
    }

    public final void setFloating(StateFlow<Boolean> stateFlow) {
        this.f7229h = stateFlow;
    }

    public final void setFloatingTaskbarTouchSlop(float f10) {
        this.f7239r = f10;
    }

    public final void setFloatingTimeoutJob(Job job) {
        this.f7241t = job;
    }

    public final void setGestureProgress(c cVar) {
        this.f7238q = cVar;
    }

    public final void setLayoutInfo(d dVar) {
        this.f7231j = dVar;
    }

    public final void setShowing(boolean z2) {
        this.f7230i = z2;
    }

    public final void setVisibilityChanged(c cVar) {
        this.f7237p = cVar;
    }

    public final void setup(QuickOptionUtil quickOptionUtil) {
        k.m(quickOptionUtil, "quickOptionUtil");
        this.f7236o = quickOptionUtil;
        if (Rune.Companion.getHOME_SUPPORT_FLOATING_TASKBAR()) {
            getSystemController().setCloseFloatingTaskbar(new j1(this));
        }
    }
}
