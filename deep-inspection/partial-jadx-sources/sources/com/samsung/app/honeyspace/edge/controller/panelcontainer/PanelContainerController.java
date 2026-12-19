package com.samsung.app.honeyspace.edge.controller.panelcontainer;

import al.b;
import android.animation.ValueAnimator;
import android.content.Context;
import android.support.v4.media.e;
import android.util.Log;
import android.view.GestureDetector;
import android.view.MotionEvent;
import android.view.ViewGroup;
import cl.d;
import com.samsung.android.sdk.cover.ScoverState;
import com.samsung.app.honeyspace.edge.common.logging.SALoggingId;
import com.samsung.app.honeyspace.edge.common.logging.SALoggingUtils;
import com.samsung.app.honeyspace.edge.ui.panelcontainer.CocktailBarPanelContainer;
import dl.c;
import hk.y;
import wk.a;
import wk.h;
import wk.i;
import wk.j;
import zk.f;
import zk.g;

/* JADX INFO: loaded from: classes2.dex */
public class PanelContainerController {
    private static final String TAG = "Edge.PanelContainerController";
    private final Context mContext;
    private g mGestureDetector;
    private h mOnUpdateListener;
    private CocktailBarPanelContainer mPanelContainer;

    public PanelContainerController(Context context) {
        this.mContext = context;
    }

    private void createCocktailBarGestureDetector() {
        this.mGestureDetector = new g(this.mContext, new f() { // from class: com.samsung.app.honeyspace.edge.controller.panelcontainer.PanelContainerController.2
            private void actRevolvingOnGeneral(boolean z2) {
                if (y.m(PanelContainerController.this.mContext)) {
                    z2 = !z2;
                }
                SALoggingUtils.sendEventLogWithoutSI(PanelContainerController.this.mContext, SALoggingId.Common.EDGE_PANELS_PANEL_REVOLVING);
                if (!z2) {
                    Log.i(PanelContainerController.TAG, "actRevolvingOnGeneral OnRevolving - prev");
                    CocktailBarPanelContainer cocktailBarPanelContainer = PanelContainerController.this.mPanelContainer;
                    if (cocktailBarPanelContainer.f8086e.getCount() < 2) {
                        a.f(cocktailBarPanelContainer.getContext()).g(false);
                        return;
                    }
                    int i6 = cocktailBarPanelContainer.f8086e.f9094i;
                    b bVar = cocktailBarPanelContainer.f8088i;
                    bVar.b();
                    bVar.a(bVar.f520d, i6 - 1);
                    cocktailBarPanelContainer.c(cocktailBarPanelContainer.f8086e.f9094i - 1);
                    cocktailBarPanelContainer.f8086e.j();
                    return;
                }
                Log.i(PanelContainerController.TAG, "actRevolvingOnGeneral OnRevolving - next");
                CocktailBarPanelContainer cocktailBarPanelContainer2 = PanelContainerController.this.mPanelContainer;
                if (cocktailBarPanelContainer2.f8086e.getCount() < 2) {
                    a.f(cocktailBarPanelContainer2.getContext()).g(false);
                    return;
                }
                int i10 = cocktailBarPanelContainer2.f8086e.f9094i;
                b bVar2 = cocktailBarPanelContainer2.f8088i;
                bVar2.b();
                int i11 = i10 + 1;
                bVar2.a(bVar2.f520d, i11);
                cocktailBarPanelContainer2.c(i11);
                cocktailBarPanelContainer2.f8086e.j();
            }

            /* JADX WARN: Code duplicated, block: B:7:0x0023 A[PHI: r0
              0x0023: PHI (r0v6 float) = (r0v2 float), (r0v3 float) binds: [B:6:0x0021, B:9:0x0029] A[DONT_GENERATE, DONT_INLINE]] */
            @Override // zk.f
            public void OnProgressRevolving(float f10) {
                CocktailBarPanelContainer cocktailBarPanelContainer = PanelContainerController.this.mPanelContainer;
                if (cocktailBarPanelContainer.f8086e.getCount() < 2) {
                    a.f(cocktailBarPanelContainer.getContext()).g(false);
                    return;
                }
                float f11 = -1.0f;
                if (f10 < -1.0f) {
                    f10 = f11;
                } else {
                    f11 = 1.0f;
                    if (f10 > 1.0f) {
                        f10 = f11;
                    }
                }
                b bVar = cocktailBarPanelContainer.f8088i;
                ValueAnimator valueAnimator = bVar.f523g;
                if (valueAnimator != null && valueAnimator.isStarted()) {
                    bVar.f523g.cancel();
                    bVar.f523g.removeAllListeners();
                    bVar.f523g = null;
                }
                float f12 = cocktailBarPanelContainer.getLayoutDirection() == 1 ? cocktailBarPanelContainer.f8086e.f9094i + f10 : cocktailBarPanelContainer.f8086e.f9094i - f10;
                bVar.e(f12);
                c cVar = cocktailBarPanelContainer.f8086e;
                int i6 = cVar.f9094i;
                double d3 = f12;
                int iA = cVar.a((int) Math.ceil(d3));
                int iA2 = cocktailBarPanelContainer.f8086e.a((int) Math.floor(d3));
                j jVarF = a.f(cocktailBarPanelContainer.getContext());
                if (i6 != iA) {
                    jVarF.a(cocktailBarPanelContainer.f8086e.getItem(iA));
                }
                if (i6 != iA2) {
                    jVarF.a(cocktailBarPanelContainer.f8086e.getItem(iA2));
                }
                cocktailBarPanelContainer.f8086e.j();
            }

            @Override // zk.f
            public void OnRevolving(boolean z2) {
                actRevolvingOnGeneral(z2);
            }

            @Override // zk.f
            public void OnRevolvingCanceled() {
                Log.i(PanelContainerController.TAG, "OnRevolvingCanceled: ");
                CocktailBarPanelContainer cocktailBarPanelContainer = PanelContainerController.this.mPanelContainer;
                b bVar = cocktailBarPanelContainer.f8088i;
                bVar.a(bVar.f520d, cocktailBarPanelContainer.f8086e.f9094i);
            }
        });
    }

    private i getCocktailBarPanelManager() {
        return a.e(this.mContext);
    }

    private j getCocktailBarPanelVisibilityManager() {
        return a.f(this.mContext);
    }

    private int getSwipeDetector(MotionEvent motionEvent) {
        zk.c cVar;
        d currentPanelView = this.mPanelContainer.getCurrentPanelView();
        if (currentPanelView == null) {
            return 0;
        }
        g gVar = this.mGestureDetector;
        int iJ = k9.a.J();
        int panelWidth = currentPanelView.getPanelWidth();
        GestureDetector gestureDetector = gVar.f26433e;
        if (gestureDetector != null && gestureDetector.onTouchEvent(motionEvent)) {
            gVar.f26437i = true;
        }
        int action = motionEvent.getAction() & ScoverState.TYPE_NFC_SMART_COVER;
        if (action == 0) {
            gVar.f26438j = motionEvent.getPointerId(motionEvent.getActionIndex());
            if (iJ != 0) {
                cVar = null;
                if (iJ == 1) {
                    cVar = new zk.c(gVar, (Object) null);
                }
            } else {
                cVar = new zk.c(gVar);
            }
            gVar.f26435g = cVar;
            gVar.f26429a = panelWidth;
            e.x("swipeDetector ACTION_DOWN event : position", iJ, "Edge.CocktailBarGestureDetector");
            zk.c cVar2 = gVar.f26435g;
            if (cVar2 != null) {
                cVar2.i(motionEvent);
            }
            gVar.f26437i = false;
            gVar.f26431c = new zk.d(gVar);
            gVar.f26430b = 0;
            return 0;
        }
        if (action != 1) {
            if (action == 2) {
                if (gVar.f26438j == -1) {
                    return 0;
                }
                zk.c cVar3 = gVar.f26435g;
                switch (cVar3.f26422k) {
                    case 0:
                        cVar3.b(motionEvent.getRawX(), motionEvent.getRawY());
                        break;
                    default:
                        cVar3.b(motionEvent.getRawX(), motionEvent.getRawY());
                        break;
                }
                return gVar.f26431c.h(motionEvent);
            }
            if (action != 3 && action != 6) {
                return 0;
            }
        }
        Log.i("Edge.CocktailBarGestureDetector", "swipeDetector ACTION_UP/POINTER_UP/CANCEL");
        if (gVar.f26438j != motionEvent.getPointerId(motionEvent.getActionIndex())) {
            return 0;
        }
        gVar.f26438j = -1;
        return gVar.f26431c.i(motionEvent);
    }

    private void initOnUpdateListener() {
        this.mOnUpdateListener = new h() { // from class: com.samsung.app.honeyspace.edge.controller.panelcontainer.PanelContainerController.1
            @Override // wk.h
            public void onAddItem(d dVar) {
                CocktailBarPanelContainer cocktailBarPanelContainer = PanelContainerController.this.mPanelContainer;
                cocktailBarPanelContainer.f8088i.b();
                d dVarB = cocktailBarPanelContainer.f8086e.b();
                if (dVarB != null) {
                    if (!dVar.equals(dVarB)) {
                        cocktailBarPanelContainer.a(dVarB, dVar);
                        cocktailBarPanelContainer.removeView(dVar);
                    } else if (!cocktailBarPanelContainer.equals(dVar.getParent())) {
                        cocktailBarPanelContainer.a(dVarB, dVar);
                    }
                }
                PanelContainerController.this.updateActivatePanelView();
            }

            @Override // wk.h
            public void onDataSetChanged() {
                CocktailBarPanelContainer cocktailBarPanelContainer = PanelContainerController.this.mPanelContainer;
                cocktailBarPanelContainer.setAdapter(cocktailBarPanelContainer.f8086e);
                PanelContainerController.this.updateActivatePanelView();
            }

            @Override // wk.h
            public boolean onRemoveItem(d dVar) {
                CocktailBarPanelContainer cocktailBarPanelContainer = PanelContainerController.this.mPanelContainer;
                b bVar = cocktailBarPanelContainer.f8088i;
                bVar.b();
                d currentPanelView = cocktailBarPanelContainer.getCurrentPanelView();
                if (dVar.equals(currentPanelView)) {
                    c cVar = cocktailBarPanelContainer.f8086e;
                    d dVarG = cVar.g(cVar.a(cVar.f9094i + 1));
                    if (dVarG != null) {
                        cocktailBarPanelContainer.addView(dVarG);
                        ViewGroup viewGroup = (ViewGroup) dVar.getParent();
                        if (viewGroup != null) {
                            viewGroup.removeView(dVar);
                        }
                        cocktailBarPanelContainer.f8086e.f9093h.remove(dVar);
                        dVarG.setTranslationX(0.0f);
                        dVarG.setTranslationY(0.0f);
                    }
                    cocktailBarPanelContainer.c(cocktailBarPanelContainer.f8086e.f(dVarG));
                    bVar.e(cocktailBarPanelContainer.f8086e.f9094i);
                    cocktailBarPanelContainer.b("prevPanel", dVarG, dVar);
                } else {
                    cocktailBarPanelContainer.b("curPanel", currentPanelView, dVar);
                    cocktailBarPanelContainer.removeView(dVar);
                    cocktailBarPanelContainer.c(cocktailBarPanelContainer.f8086e.f(currentPanelView));
                    bVar.e(cocktailBarPanelContainer.f8086e.f9094i);
                }
                PanelContainerController.this.updateActivatePanelView();
                return false;
            }

            @Override // wk.h
            public void onShowItem(d dVar) {
                CocktailBarPanelContainer cocktailBarPanelContainer = PanelContainerController.this.mPanelContainer;
                b bVar = cocktailBarPanelContainer.f8088i;
                bVar.b();
                int iF = cocktailBarPanelContainer.f8086e.f(dVar);
                if (iF < 0) {
                    Log.i("Edge.CocktailBarPanelContainer", "onShowItem : invalid panel index " + dVar);
                } else {
                    int i6 = cocktailBarPanelContainer.f8086e.f9094i;
                    if (i6 != iF) {
                        bVar.e(i6);
                    }
                    if (!cocktailBarPanelContainer.equals(dVar.getParent())) {
                        cocktailBarPanelContainer.addView(dVar);
                    }
                    cocktailBarPanelContainer.c(cocktailBarPanelContainer.f8086e.f(dVar));
                    bVar.e(cocktailBarPanelContainer.f8086e.f9094i);
                    if (CocktailBarPanelContainer.f8085j) {
                        Log.i("Edge.CocktailBarPanelContainer", "onShowItem : " + dVar.getLabel() + ", currIndex : " + i6 + ", showPanelIndex : " + iF + ", equal : " + cocktailBarPanelContainer.equals(dVar.getParent()));
                    }
                }
                PanelContainerController.this.updateActivatePanelView();
            }
        };
    }

    private void setPanelManagerUpdateListener() {
        if (this.mOnUpdateListener == null) {
            initOnUpdateListener();
        }
        getCocktailBarPanelManager().f25094e = this.mOnUpdateListener;
    }

    private void updatePanelContainerWidth() {
        ViewGroup.LayoutParams layoutParams = this.mPanelContainer.getLayoutParams();
        layoutParams.width = hk.j.g(this.mContext) + hk.j.c(hk.f.b().a());
        this.mPanelContainer.setLayoutParams(layoutParams);
    }

    public void cancelGestureDetecting() {
        int i6;
        g gVar = this.mGestureDetector;
        if (gVar == null || (i6 = gVar.f26430b) == 9 || i6 == 0) {
            return;
        }
        Log.i("Edge.CocktailBarGestureDetector", "cancelGestureDetecting: " + gVar.f26430b);
        gVar.f26430b = 9;
        gVar.f26434f.OnRevolvingCanceled();
    }

    public boolean detectGesture(MotionEvent motionEvent) {
        if (this.mGestureDetector == null || this.mPanelContainer == null) {
            return false;
        }
        int swipeDetector = getSwipeDetector(motionEvent);
        if (swipeDetector == 1) {
            SALoggingUtils.setIsRevolved(true);
            return true;
        }
        if (swipeDetector == 2) {
            Log.i(TAG, "detectRevolveGesture : true gesture=" + swipeDetector);
            SALoggingUtils.setIsRevolved(true);
            return true;
        }
        if (swipeDetector == 3 || swipeDetector == 6 || swipeDetector == 7 || swipeDetector == 8 || swipeDetector == 10) {
            e.x("detectRevolveGesture : true gesture=", swipeDetector, TAG);
            return true;
        }
        e.x("detectRevolveGesture : false gesture=", swipeDetector, TAG);
        return false;
    }

    public CocktailBarPanelContainer getPanelContainer() {
        return this.mPanelContainer;
    }

    public void initAdapter() {
        this.mPanelContainer.setAdapter(getCocktailBarPanelManager().f25093d);
        updateActivatePanelView();
    }

    public void initContainers(CocktailBarPanelContainer cocktailBarPanelContainer) {
        this.mPanelContainer = cocktailBarPanelContainer;
        updatePanelContainerWidth();
        createCocktailBarGestureDetector();
        setPanelManagerUpdateListener();
    }

    public void onConfigurationChanged() {
        initAdapter();
    }

    public void onDestroy() {
        CocktailBarPanelContainer cocktailBarPanelContainer = this.mPanelContainer;
        if (cocktailBarPanelContainer != null) {
            cocktailBarPanelContainer.f8088i.b();
            if (cocktailBarPanelContainer.f8087h != null) {
                j jVarF = a.f(cocktailBarPanelContainer.getContext());
                jVarF.f25104d.remove(cocktailBarPanelContainer.f8087h);
                cocktailBarPanelContainer.f8087h = null;
            }
        }
        if (this.mOnUpdateListener != null) {
            this.mOnUpdateListener = null;
            getCocktailBarPanelManager().f25094e = null;
        }
    }

    public void removeAllPanelView() {
        CocktailBarPanelContainer cocktailBarPanelContainer = this.mPanelContainer;
        if (cocktailBarPanelContainer != null) {
            cocktailBarPanelContainer.removeAllViews();
        }
    }

    public void updateActivatePanelView() {
        d currentPanelView = this.mPanelContainer.getCurrentPanelView();
        if (currentPanelView != null) {
            getCocktailBarPanelVisibilityManager().h(currentPanelView);
        }
    }
}
