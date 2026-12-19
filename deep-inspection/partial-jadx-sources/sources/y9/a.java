package y9;

import aa.i;
import aa.m;
import aa.p;
import android.content.Context;
import android.util.Log;
import android.view.MotionEvent;
import android.view.ViewConfiguration;
import android.widget.EditText;
import com.honeyspace.common.di.HoneySpaceInfo;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.quickoption.QuickOptionUtil;
import com.honeyspace.search.ui.honeypot.presentation.content.animatable.EnterAnimateRecyclerView;
import dagger.hilt.android.qualifiers.ApplicationContext;
import f9.o;
import gi.k;
import i4.e;
import javax.inject.Inject;
import mm.j;
import mm.n;
import r9.h;
import s9.o0;
import tl.d;

/* JADX INFO: loaded from: classes.dex */
public final class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final QuickOptionUtil f25974a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final b f25975b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final HoneySpaceInfo f25976c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final String f25977d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final int f25978e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final float f25979f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public float f25980g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public float f25981h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public float f25982i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public boolean f25983j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public boolean f25984k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final j f25985l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final j f25986m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public d f25987n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public o0 f25988o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public h f25989p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public i f25990q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public boolean f25991r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public float f25992s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public float f25993t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public final float f25994u;

    @Inject
    public a(@ApplicationContext Context context, QuickOptionUtil quickOptionUtil, b bVar, HoneySpaceInfo honeySpaceInfo) {
        k.m(context, "context");
        k.m(quickOptionUtil, "quickOptionUtil");
        k.m(bVar, "sipController");
        k.m(honeySpaceInfo, "honeySpaceInfo");
        this.f25974a = quickOptionUtil;
        this.f25975b = bVar;
        this.f25976c = honeySpaceInfo;
        this.f25977d = "GestureController";
        this.f25978e = 1;
        this.f25979f = -1.0f;
        this.f25980g = -1.0f;
        this.f25981h = -1.0f;
        this.f25982i = -1.0f;
        this.f25983j = true;
        this.f25984k = true;
        this.f25985l = e.n(context, 2);
        this.f25986m = e.n(context, 3);
        this.f25992s = -1.0f;
        this.f25993t = -1.0f;
        float scaledTouchSlop = ViewConfiguration.get(context).getScaledTouchSlop() * 2.0f;
        this.f25994u = scaledTouchSlop;
        Log.i("GestureController", "SCROLL_THRESHOLD: " + scaledTouchSlop);
    }

    /* JADX WARN: Code duplicated, block: B:119:0x01b4  */
    /* JADX WARN: Code duplicated, block: B:11:0x003b  */
    /* JADX WARN: Code duplicated, block: B:12:0x003d  */
    /* JADX WARN: Code duplicated, block: B:14:0x0040  */
    /* JADX WARN: Code duplicated, block: B:16:0x0046  */
    /* JADX WARN: Code duplicated, block: B:17:0x0048  */
    /* JADX WARN: Code duplicated, block: B:19:0x004b  */
    /* JADX WARN: Code duplicated, block: B:20:0x004d  */
    /* JADX WARN: Code duplicated, block: B:30:0x007b  */
    /* JADX WARN: Code duplicated, block: B:32:0x007e  */
    /* JADX WARN: Code duplicated, block: B:76:0x011e  */
    /* JADX WARN: Code duplicated, block: B:7:0x002f  */
    /* JADX WARN: Code duplicated, block: B:9:0x0035  */
    public final boolean a(MotionEvent motionEvent) {
        boolean zHandleTouchEvent$default;
        boolean z2;
        boolean z3;
        float fAbs;
        float f10;
        boolean z9;
        boolean z10;
        boolean z11;
        boolean zCanScrollVertically;
        boolean zCanScrollVertically2;
        h hVar;
        boolean zB;
        boolean z12;
        EditText editTextA;
        EditText editTextA2;
        k.m(motionEvent, "event");
        int action = motionEvent.getAction();
        String str = this.f25977d;
        n nVar = null;
        float f11 = this.f25979f;
        QuickOptionUtil quickOptionUtil = this.f25974a;
        if (action == 0) {
            this.f25992s = motionEvent.getX();
            this.f25993t = motionEvent.getY();
            if (QuickOptionUtil.Companion.isShowQuickOption()) {
                zHandleTouchEvent$default = QuickOptionUtil.DefaultImpls.handleTouchEvent$default(quickOptionUtil, motionEvent, false, 2, null);
            } else {
                if (motionEvent.getAction() == 2) {
                    if (this.f25992s == f11) {
                        z2 = true;
                    } else {
                        z2 = false;
                    }
                    if (z2) {
                        z3 = false;
                    } else {
                        if (this.f25993t == f11) {
                            z10 = true;
                        } else {
                            z10 = false;
                        }
                        if (z10) {
                            z3 = false;
                        } else {
                            z3 = true;
                        }
                    }
                    if (z3 && QuickOptionUtil.Companion.isShowQuickOption()) {
                        fAbs = Math.abs(this.f25992s - motionEvent.getX());
                        f10 = this.f25994u;
                        if (fAbs <= f10 || Math.abs(this.f25993t - motionEvent.getY()) > f10) {
                            z9 = true;
                        } else {
                            z9 = false;
                        }
                        if (z9) {
                            Log.i(str, "handleTouchForQuickOption: close by scroll");
                            quickOptionUtil.close();
                            this.f25992s = f11;
                            this.f25993t = f11;
                        }
                    }
                }
                zHandleTouchEvent$default = false;
            }
        } else {
            if (motionEvent.getAction() == 2) {
                if (this.f25992s == f11) {
                    z2 = true;
                } else {
                    z2 = false;
                }
                if (z2) {
                    z3 = false;
                } else {
                    if (this.f25993t == f11) {
                        z10 = true;
                    } else {
                        z10 = false;
                    }
                    if (z10) {
                        z3 = true;
                    } else {
                        z3 = false;
                    }
                }
                if (z3) {
                    fAbs = Math.abs(this.f25992s - motionEvent.getX());
                    f10 = this.f25994u;
                    if (fAbs <= f10) {
                        z9 = true;
                    } else {
                        z9 = true;
                    }
                    if (z9) {
                        Log.i(str, "handleTouchForQuickOption: close by scroll");
                        quickOptionUtil.close();
                        this.f25992s = f11;
                        this.f25993t = f11;
                    }
                }
            }
            zHandleTouchEvent$default = false;
        }
        boolean z13 = zHandleTouchEvent$default || this.f25991r;
        this.f25991r = z13;
        if (!z13) {
            int action2 = motionEvent.getAction();
            if (action2 != 0) {
                if (action2 == 1) {
                    float f12 = this.f25982i;
                    if (!(f12 == f11) && Math.abs(f12 - motionEvent.getY()) > ((Number) this.f25986m.getValue()).intValue()) {
                        b bVar = this.f25975b;
                        aa.e eVar = bVar.f25995e;
                        zB = (eVar == null || (editTextA2 = eVar.a()) == null) ? false : hi.a.b(editTextA2);
                        if (o.c()) {
                            aa.e eVar2 = bVar.f25995e;
                            if (eVar2 != null && (editTextA = eVar2.a()) != null) {
                                LogTagBuildersKt.info(bVar, "resizeKeyboard");
                                hi.a.c(editTextA);
                                nVar = n.f17980a;
                            }
                            if (nVar == null) {
                                LogTagBuildersKt.info(bVar, "resizeKeyboard fail " + bVar.f25995e);
                            }
                        } else {
                            bVar.a(false);
                        }
                    }
                }
                if (!zB || this.f25991r) {
                    z12 = true;
                } else {
                    z12 = false;
                }
                this.f25991r = z12;
            } else {
                this.f25982i = motionEvent.getY();
            }
            zB = false;
            if (zB) {
                z12 = true;
            } else {
                z12 = true;
            }
            this.f25991r = z12;
        }
        if (!this.f25991r) {
            if (this.f25988o == null) {
                Log.i(str, "handleTouchForSwipeGesture: no list for scroll");
            } else {
                int action3 = motionEvent.getAction();
                if (action3 == 0) {
                    i iVar = this.f25990q;
                    if (iVar != null) {
                        p pVar = iVar.f285a.f6354p;
                        z11 = pVar instanceof aa.n ? true : pVar instanceof m;
                    } else {
                        z11 = false;
                    }
                    HoneySpaceInfo honeySpaceInfo = this.f25976c;
                    Log.i(str, "handleTouchForSwipeGesture: " + honeySpaceInfo.isHomeOnlySpace() + z11 + " " + this.f25990q);
                    if (honeySpaceInfo.isHomeOnlySpace() && z11) {
                        this.f25980g = motionEvent.getX();
                        this.f25981h = motionEvent.getY();
                        o0 o0Var = this.f25988o;
                        if (o0Var != null) {
                            EnterAnimateRecyclerView enterAnimateRecyclerView = o0Var.f22236a.f22248g;
                            zCanScrollVertically = enterAnimateRecyclerView != null ? enterAnimateRecyclerView.canScrollVertically(-1) : false;
                        } else {
                            zCanScrollVertically = true;
                        }
                        this.f25983j = zCanScrollVertically;
                        o0 o0Var2 = this.f25988o;
                        if (o0Var2 != null) {
                            EnterAnimateRecyclerView enterAnimateRecyclerView2 = o0Var2.f22236a.f22248g;
                            zCanScrollVertically2 = enterAnimateRecyclerView2 != null ? enterAnimateRecyclerView2.canScrollVertically(1) : false;
                        } else {
                            zCanScrollVertically2 = true;
                        }
                        this.f25984k = zCanScrollVertically2;
                    } else {
                        this.f25980g = f11;
                        this.f25981h = f11;
                    }
                } else if (action3 == 1) {
                    float f13 = this.f25980g;
                    if (f13 == f11) {
                        Log.i(str, "handleTouchForSwipeGesture: invalid touch");
                    } else {
                        if (this.f25981h == f11) {
                            Log.i(str, "handleTouchForSwipeGesture: invalid touch");
                        } else {
                            float x2 = f13 - motionEvent.getX();
                            float y2 = this.f25981h - motionEvent.getY();
                            if (Math.abs(x2) > Math.abs(y2)) {
                                Log.i(str, "handleTouchForSwipeGesture: invalid direction");
                            } else if (Math.abs(y2) <= ((Number) this.f25985l.getValue()).intValue()) {
                                Log.i(str, "handleTouchForSwipeGesture: not over threshold");
                            } else {
                                if (y2 < 0.0f && !this.f25983j) {
                                    h hVar2 = this.f25989p;
                                    if (hVar2 != null) {
                                        hVar2.b(this.f25978e);
                                    }
                                } else if (y2 > 0.0f && !this.f25984k && (hVar = this.f25989p) != null) {
                                    hVar.b(0);
                                }
                                this.f25983j = true;
                                this.f25984k = true;
                            }
                        }
                    }
                }
            }
            this.f25991r = this.f25991r;
        }
        if (motionEvent.getAction() == 1) {
            this.f25991r = false;
        }
        return this.f25991r;
    }
}
