package com.samsung.app.honeyspace.edge.controller;

import android.app.PendingIntent;
import android.content.ComponentName;
import android.content.Context;
import android.os.Bundle;
import android.util.Log;
import android.util.SparseArray;
import android.view.View;
import android.widget.AbsListView;
import android.widget.RemoteViews;
import cl.d;
import cl.f;
import cl.h;
import cl.m;
import com.samsung.android.cocktailbar.Cocktail;
import com.samsung.android.cocktailbar.CocktailHost;
import com.samsung.app.honeyspace.edge.controller.traystate.TrayStateController;
import hk.j;
import i4.e;
import wk.i;
import zn.a;

/* JADX INFO: loaded from: classes2.dex */
public class CocktailHostController {
    private static final String TAG = "Edge.CocktailHostController";
    private CocktailHost.ICallbackListener mCallbackListener = null;
    private CocktailHost mCocktailHost;
    private final CocktailUpdateHandler mCocktailUpdateHandler;
    private final Context mContext;
    private final i mPanelManager;
    private final TrayStateController mTrayStateController;
    private final CocktailBarUiController mUiController;
    private final CocktailBarUiHandler mUiHandler;

    public CocktailHostController(Context context, CocktailBarUiController cocktailBarUiController, CocktailBarUiHandler cocktailBarUiHandler, i iVar, TrayStateController trayStateController, CocktailUpdateHandler cocktailUpdateHandler) {
        this.mContext = context;
        this.mUiController = cocktailBarUiController;
        this.mUiHandler = cocktailBarUiHandler;
        this.mPanelManager = iVar;
        this.mTrayStateController = trayStateController;
        this.mCocktailUpdateHandler = cocktailUpdateHandler;
    }

    private CocktailHost.ICallbackListener getCallbackListener() {
        return new CocktailHost.ICallbackListener() { // from class: com.samsung.app.honeyspace.edge.controller.CocktailHostController.1
            public void onChangeVisibleEdgeService(boolean z2, int i6) {
                if (j.j(CocktailHostController.this.mContext)) {
                    return;
                }
                e.t("onChangeVisibleEdgeService: ", z2, CocktailHostController.TAG);
                CocktailHostController.this.mTrayStateController.setVisibleByEdgePolicy(z2);
            }

            public void onCloseCocktail(int i6, int i10, int i11) {
                if (j.j(CocktailHostController.this.mContext)) {
                    return;
                }
                android.support.v4.media.e.x("onCloseCocktail: ", i6, CocktailHostController.TAG);
                CocktailHostController.this.mCocktailUpdateHandler.removeMessages(i6);
                CocktailHostController.this.mUiController.collapseTray(0);
            }

            public void onNotePauseComponent(ComponentName componentName) {
            }

            public void onNoteResumeComponent(ComponentName componentName) {
                if (j.j(CocktailHostController.this.mContext)) {
                    return;
                }
                CocktailHostController.this.mUiHandler.sendOnNoteResumeComponent(componentName);
            }

            public void onNotifyKeyguardState(boolean z2, int i6) {
                e.t("onNotifyKeyguardState: enable : ", z2, CocktailHostController.TAG);
            }

            public void onNotifyWakeUpModeState(boolean z2, int i6, int i10) {
            }

            public void onPackageSuspendChanged(Cocktail cocktail) {
                if (j.j(CocktailHostController.this.mContext)) {
                    return;
                }
                int cocktailId = cocktail.getCocktailId();
                boolean zIsPackageSuspended = cocktail.isPackageSuspended();
                Log.i(CocktailHostController.TAG, "onPackageSuspend : " + zIsPackageSuspended + ", id=" + cocktailId);
                d dVarD = CocktailHostController.this.mPanelManager.d(cocktailId);
                if (dVarD == null) {
                    return;
                }
                if (zIsPackageSuspended) {
                    dVarD.b();
                } else {
                    dVarD.s();
                }
            }

            public void onPartiallyUpdateCocktail(int i6, RemoteViews remoteViews, int i10) {
                i iVar;
                d dVarD;
                if (j.j(CocktailHostController.this.mContext)) {
                    return;
                }
                android.support.v4.media.e.x("onPartiallyUpdateCocktail: ", i6, CocktailHostController.TAG);
                if (remoteViews == null || CocktailHostController.this.mPanelManager == null || (dVarD = (iVar = CocktailHostController.this.mPanelManager).d(i6)) == null) {
                    return;
                }
                iVar.A(dVarD, remoteViews);
            }

            public void onPartiallyUpdateHelpView(int i6, RemoteViews remoteViews, int i10) {
                d dVarD;
                if (j.j(CocktailHostController.this.mContext)) {
                    return;
                }
                android.support.v4.media.e.x("onPartiallyUpdateHelpView: ", i6, CocktailHostController.TAG);
                if (remoteViews == null || CocktailHostController.this.mPanelManager == null || (dVarD = CocktailHostController.this.mPanelManager.d(i6)) == null) {
                    return;
                }
                dVarD.x(remoteViews);
                Cocktail cocktail = dVarD.getCocktail();
                if (cocktail != null) {
                    CocktailHostController.this.mTrayStateController.requestUpdateDescriptionLayout(cocktail);
                }
            }

            public void onRemoveCocktail(int i6, int i10) {
                if (j.j(CocktailHostController.this.mContext)) {
                    return;
                }
                android.support.v4.media.e.x("onRemoveCocktail: ", i6, CocktailHostController.TAG);
                CocktailHostController.this.mCocktailUpdateHandler.removeMessages(i6);
                if (CocktailHostController.this.mPanelManager == null) {
                    android.support.v4.media.e.x("onRemoveCocktail: panel manager invalid ", i6, CocktailHostController.TAG);
                } else {
                    CocktailHostController.this.mUiController.prepareRemovePanel(i6);
                    CocktailHostController.this.mPanelManager.v(i6);
                }
            }

            public void onSendExtraDataToCocktailBar(Bundle bundle, int i6) {
            }

            public void onSetDisableTickerView(int i6, int i10) {
            }

            public void onSetPullToRefresh(int i6, int i10, PendingIntent pendingIntent) {
                if (j.j(CocktailHostController.this.mContext)) {
                    return;
                }
                android.support.v4.media.e.x("onSetPullToRefresh: ", i6, CocktailHostController.TAG);
                if (CocktailHostController.this.mPanelManager == null) {
                    return;
                }
                d dVarD = CocktailHostController.this.mPanelManager.d(i6);
                if (dVarD instanceof h) {
                    h hVar = (h) dVarD;
                    f fVar = hVar.A;
                    if (fVar instanceof m) {
                        m mVar = (m) fVar;
                        Cocktail cocktail = hVar.f4644e;
                        View view = mVar.f4675j;
                        if (view == null) {
                            return;
                        }
                        View viewFindViewById = view.findViewById(i10);
                        if (viewFindViewById instanceof AbsListView) {
                            AbsListView absListView = (AbsListView) viewFindViewById;
                            SparseArray sparseArray = mVar.f4679n;
                            if (pendingIntent != null) {
                                sparseArray.put(i10, pendingIntent);
                                mVar.m(cocktail);
                                mVar.t(mVar.f4675j);
                            } else {
                                sparseArray.remove(i10);
                                mVar.m(cocktail);
                                absListView.setOnScrollListener(null);
                            }
                        }
                    }
                }
            }

            public void onShowCocktail(int i6, int i10) {
                if (j.j(CocktailHostController.this.mContext)) {
                    return;
                }
                CocktailHostController.this.mCocktailUpdateHandler.sendShowCocktail(i6, CocktailHostController.this.mUiController.isExpandableTray(), 1);
            }

            public void onSwitchDefaultCocktail(int i6) {
            }

            public void onUpdateCocktail(int i6, Cocktail cocktail, int i10) {
                if (j.j(CocktailHostController.this.mContext)) {
                    return;
                }
                android.support.v4.media.e.x("onUpdateCocktail: ", i6, CocktailHostController.TAG);
                if (j.h(CocktailHostController.this.mContext)) {
                    j.p(CocktailHostController.this.mContext);
                }
                if (cocktail.getCocktailInfo() == null) {
                    Log.e(CocktailHostController.TAG, "onUpdateCocktail: getCocktailInfo is null - " + i6);
                } else if (CocktailHostController.this.mPanelManager.d(i6) == null) {
                    CocktailHostController.this.mUiController.handleUpdateCocktail(cocktail);
                } else {
                    CocktailHostController.this.mCocktailUpdateHandler.sendUpdateCocktail(cocktail, i6);
                }
            }

            public void onUpdateToolLauncher(int i6) {
            }

            public void onViewDataChanged(int i6, int i10, int i11) {
                if (j.j(CocktailHostController.this.mContext)) {
                    return;
                }
                Log.i(CocktailHostController.TAG, "onViewDataChanged : cocktailId = " + i6 + " viewId = " + i10);
                d dVarD = CocktailHostController.this.mPanelManager.d(i6);
                if (dVarD instanceof h) {
                    h hVar = (h) dVarD;
                    f fVar = hVar.A;
                    if (fVar instanceof m) {
                        ((m) fVar).u(i10);
                    }
                    CocktailHostController.this.mTrayStateController.viewDataChanged(hVar, i10);
                }
            }
        };
    }

    public void createCocktailHost() {
        if (this.mCocktailHost != null) {
            return;
        }
        boolean zI = a.I(this.mContext);
        this.mCallbackListener = getCallbackListener();
        this.mCocktailHost = new CocktailHost(this.mContext, zI ? 1 : 0, this.mCallbackListener);
    }

    public CocktailHost getCocktailHost() {
        return this.mCocktailHost;
    }

    public void startListening(boolean z2) {
        oc.a aVarR = oc.a.r();
        aVarR.getClass();
        oc.a.C(this.mContext, TAG, "startListening loadEdgePanel : " + z2);
        if (this.mCocktailHost == null) {
            return;
        }
        int i6 = (z2 && a.I(this.mContext)) ? 1 : 0;
        this.mCocktailHost.startListening(i6);
        oc.a aVarR2 = oc.a.r();
        aVarR2.getClass();
        oc.a.C(this.mContext, TAG, "startListening category : " + i6);
    }

    public void stopListening() {
        CocktailHost cocktailHost = this.mCocktailHost;
        if (cocktailHost != null) {
            cocktailHost.stopListening();
            this.mCocktailHost = null;
            this.mCallbackListener = null;
        }
    }
}
