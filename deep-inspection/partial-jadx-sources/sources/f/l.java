package f;

import android.animation.ValueAnimator;
import android.app.ActivityOptions;
import android.content.ActivityNotFoundException;
import android.content.ComponentName;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.os.Bundle;
import android.os.Handler;
import android.os.Message;
import android.os.UserHandle;
import android.util.Log;
import android.util.TypedValue;
import android.widget.EdgeEffect;
import android.widget.Toast;
import androidx.core.widget.NestedScrollView;
import com.honeyspace.transition.data.AppTransitionParams;
import com.honeyspace.ui.common.widget.WidgetSearchProvider;
import com.samsung.android.app.SemUiSupportService;
import com.samsung.app.honeyspace.edge.CocktailBarService;
import com.samsung.app.honeyspace.edge.cocktailsettings.EdgePanels;
import com.samsung.app.honeyspace.edge.cocktailsettings.ReorderPanels;
import com.samsung.app.honeyspace.edge.cocktailsettings.search.PanelSearchActivity;
import com.samsung.app.honeyspace.edge.settings.CocktailBarUiControllerProvider;
import com.samsung.app.honeyspace.edge.ui.view.CocktailBarIndicatorView;
import com.samsung.app.honeyspace.edge.ui.view.CocktailSettingView;
import com.sec.android.app.launcher.R;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import java.util.WeakHashMap;

/* JADX INFO: loaded from: classes.dex */
public final class l extends Handler {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f10024a = 0;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final WeakReference f10025b;

    public l(CocktailSettingView cocktailSettingView) {
        this.f10025b = new WeakReference(cocktailSettingView);
    }

    @Override // android.os.Handler
    public final void dispatchMessage(Message message) {
        bl.c cVar;
        switch (this.f10024a) {
            case 7:
                if (message.what == 0 && (cVar = (bl.c) this.f10025b.get()) != null) {
                    cVar.setVisibility(8);
                    ((com.samsung.app.honeyspace.edge.controller.traystate.e) cVar.f3899l).a();
                    break;
                }
                break;
            default:
                super.dispatchMessage(message);
                break;
        }
    }

    @Override // android.os.Handler
    public final void handleMessage(Message message) {
        com.samsung.app.honeyspace.edge.backup.b bVar;
        WeakReference weakReference = this.f10025b;
        boolean z2 = false;
        int i6 = 1;
        switch (this.f10024a) {
            case 0:
                int i10 = message.what;
                if (i10 == -3 || i10 == -2 || i10 == -1) {
                    ((DialogInterface.OnClickListener) message.obj).onClick((DialogInterface) weakReference.get(), message.what);
                    break;
                } else if (i10 == 1) {
                    ((DialogInterface) message.obj).dismiss();
                    break;
                }
                break;
            case 1:
                NestedScrollView nestedScrollView = (NestedScrollView) weakReference.get();
                if (nestedScrollView != null) {
                    float f10 = NestedScrollView.f1667j0;
                    if (message.what == 1) {
                        int scrollRange = nestedScrollView.getScrollRange();
                        long jCurrentTimeMillis = System.currentTimeMillis();
                        nestedScrollView.T = (jCurrentTimeMillis - nestedScrollView.U) / 1000;
                        if (jCurrentTimeMillis - nestedScrollView.W >= nestedScrollView.V) {
                            int iApplyDimension = (int) (TypedValue.applyDimension(1, 10.0f, nestedScrollView.f1671b0.getResources().getDisplayMetrics()) + 0.5f);
                            nestedScrollView.H = iApplyDimension;
                            long j10 = nestedScrollView.T;
                            if (j10 > 2 && j10 < 4) {
                                nestedScrollView.H = iApplyDimension + ((int) (((double) iApplyDimension) * 0.1d));
                            } else if (j10 >= 4 && j10 < 5) {
                                nestedScrollView.H = iApplyDimension + ((int) (((double) iApplyDimension) * 0.2d));
                            } else if (j10 >= 5) {
                                nestedScrollView.H = iApplyDimension + ((int) (((double) iApplyDimension) * 0.3d));
                            }
                            int i11 = nestedScrollView.S == 2 ? nestedScrollView.H * (-1) : nestedScrollView.H * 1;
                            WeakHashMap weakHashMap = y0.y0.f25901a;
                            y0.l0.d(nestedScrollView);
                            if ((i11 < 0 && nestedScrollView.getScrollY() > 0) || (i11 > 0 && nestedScrollView.getScrollY() < scrollRange)) {
                                nestedScrollView.y(2, 1);
                                if (!nestedScrollView.k(0, i11, null, null, 1)) {
                                    nestedScrollView.x(0, i11, AppTransitionParams.TransitionParams.CLOSING_TRANSITION_DURATION_MS);
                                } else if (nestedScrollView.f1673d0 && (!nestedScrollView.canScrollVertically(-1) || nestedScrollView.f0 != 0)) {
                                    int i12 = nestedScrollView.f0 - i11;
                                    nestedScrollView.f0 = i12;
                                    if (i12 < 0) {
                                        nestedScrollView.f0 = 0;
                                    } else {
                                        int i13 = nestedScrollView.f1676g0;
                                        if (i12 > i13) {
                                            nestedScrollView.f0 = i13;
                                        }
                                    }
                                }
                                nestedScrollView.P.sendEmptyMessageDelayed(1, 7L);
                                break;
                            } else {
                                int overScrollMode = nestedScrollView.getOverScrollMode();
                                if (overScrollMode == 0 || (overScrollMode == 1 && scrollRange > 0)) {
                                    z2 = true;
                                }
                                if (z2 && !nestedScrollView.f1670a0) {
                                    int i14 = nestedScrollView.S;
                                    EdgeEffect edgeEffect = nestedScrollView.f1683l;
                                    EdgeEffect edgeEffect2 = nestedScrollView.f1682k;
                                    if (i14 == 2) {
                                        edgeEffect2.setSize((nestedScrollView.getWidth() - nestedScrollView.getPaddingLeft()) - nestedScrollView.getPaddingRight(), nestedScrollView.getHeight());
                                        edgeEffect2.onAbsorb(10000);
                                        if (!edgeEffect.isFinished()) {
                                            edgeEffect.onRelease();
                                        }
                                    } else if (i14 == 1) {
                                        edgeEffect.setSize((nestedScrollView.getWidth() - nestedScrollView.getPaddingLeft()) - nestedScrollView.getPaddingRight(), nestedScrollView.getHeight());
                                        edgeEffect.onAbsorb(10000);
                                        if (!edgeEffect2.isFinished()) {
                                            edgeEffect2.onRelease();
                                        }
                                    }
                                    if (!edgeEffect2.isFinished() || !edgeEffect.isFinished()) {
                                        nestedScrollView.invalidate();
                                    }
                                    nestedScrollView.f1670a0 = true;
                                }
                                if (!z2 && !nestedScrollView.f1670a0) {
                                    nestedScrollView.f1670a0 = true;
                                    break;
                                }
                            }
                        }
                    }
                }
                break;
            case 2:
                SemUiSupportService semUiSupportService = (CocktailBarService) weakReference.get();
                if (message.what == 1 && !zn.a.I(semUiSupportService.getContext())) {
                    oc.a aVarR = oc.a.r();
                    Context context = semUiSupportService.getContext();
                    aVarR.getClass();
                    oc.a.C(context, "Edge.CocktailBarService", "EdgeSettingObserver : edge panel = false");
                    semUiSupportService.stopSelf();
                    break;
                }
                break;
            case 3:
                if (message.what == 2 && (bVar = (com.samsung.app.honeyspace.edge.backup.b) weakReference.get()) != null) {
                    bVar.f7827o = false;
                    break;
                }
                break;
            case 4:
                EdgePanels edgePanels = (EdgePanels) weakReference.get();
                if (edgePanels != null) {
                    int i15 = message.what;
                    if (i15 != -4) {
                        if (i15 == -3) {
                            int i16 = message.arg1;
                            ComponentName componentName = (ComponentName) message.obj;
                            try {
                                Intent intent = new Intent();
                                intent.setComponent(componentName);
                                String packageName = componentName.getPackageName();
                                if (packageName.equals(WidgetSearchProvider.LAUNCHER_PACKAGE) || packageName.equals("com.samsung.android.service.peoplestripe") || packageName.equals("com.samsung.android.app.taskedge")) {
                                    intent.setFlags(268435456);
                                }
                                if (zn.a.L(edgePanels)) {
                                    ActivityOptions activityOptionsMakeBasic = ActivityOptions.makeBasic();
                                    if (zn.a.f26466r == null) {
                                        zn.a.f26466r = new bk.a(0);
                                    }
                                    bk.a aVar = zn.a.f26466r;
                                    aVar.getClass();
                                    aVar.invokeNormalMethod(activityOptionsMakeBasic, "setForceLaunchWindowingMode", new Class[]{Integer.TYPE}, 1);
                                    if (zn.a.f26462n == null) {
                                        zn.a.f26462n = new bk.a(1);
                                    }
                                    bk.a aVar2 = zn.a.f26462n;
                                    Bundle bundle = activityOptionsMakeBasic.toBundle();
                                    UserHandle userHandleForUid = UserHandle.getUserHandleForUid(i16);
                                    aVar2.getClass();
                                    aVar2.invokeNormalMethod(edgePanels, "startActivityAsUser", new Class[]{Intent.class, Bundle.class, UserHandle.class}, intent, bundle, userHandleForUid);
                                } else {
                                    if (zn.a.f26462n == null) {
                                        zn.a.f26462n = new bk.a(1);
                                    }
                                    bk.a aVar3 = zn.a.f26462n;
                                    UserHandle userHandleForUid2 = UserHandle.getUserHandleForUid(i16);
                                    aVar3.getClass();
                                    aVar3.invokeNormalMethod(edgePanels, "startActivityAsUser", new Class[]{Intent.class, UserHandle.class}, intent, userHandleForUid2);
                                }
                            } catch (ActivityNotFoundException e3) {
                                Log.e("Edge.EdgePanels", e3.getMessage(), e3);
                                return;
                            }
                        } else if (i15 == -2) {
                            boolean zBooleanValue = ((Boolean) message.obj).booleanValue();
                            oc.a aVarR2 = oc.a.r();
                            aVarR2.getClass();
                            oc.a.C(edgePanels.getBaseContext(), "Edge.EdgePanels", "startService : launchCocktail " + zBooleanValue);
                            if (zBooleanValue) {
                                edgePanels.startService(new Intent(edgePanels, (Class<?>) CocktailBarService.class));
                                zn.a.a0(edgePanels.getBaseContext(), 1);
                            } else {
                                zn.a.a0(edgePanels.getBaseContext(), 0);
                            }
                        } else if (i15 != -1) {
                            edgePanels.j(i15);
                        } else {
                            edgePanels.getBaseContext().getContentResolver().call(CocktailBarUiControllerProvider.f8063i, "openCocktailPanel", (String) null, (Bundle) null);
                        }
                    } else if (edgePanels.h()) {
                        edgePanels.m();
                        int itemCount = edgePanels.f7845e.getItemCount();
                        if (edgePanels.f7857s != itemCount) {
                            edgePanels.f7847i.w0(itemCount - 1);
                            edgePanels.f7857s = itemCount;
                        }
                    }
                }
                break;
            case 5:
                ReorderPanels reorderPanels = (ReorderPanels) weakReference.get();
                if (reorderPanels != null) {
                    int i17 = ReorderPanels.f7913k;
                    if (message.what == 1) {
                        tm.a.v0(reorderPanels.getBaseContext(), reorderPanels.f7915h.f23243e);
                        k9.c.w0(reorderPanels.getBaseContext(), reorderPanels.f7915h.f23243e);
                    }
                }
                break;
            case 6:
                PanelSearchActivity panelSearchActivity = (PanelSearchActivity) weakReference.get();
                if (panelSearchActivity != null) {
                    if (message.what != -3) {
                        Object obj = message.obj;
                        if (obj != null) {
                            yj.b bVar2 = (yj.b) obj;
                            if (panelSearchActivity.f7974y) {
                                if (panelSearchActivity.i() > 1 || !bVar2.f26159q) {
                                    boolean z3 = !bVar2.f26159q;
                                    bVar2.f26159q = z3;
                                    if (z3 && panelSearchActivity.i() > 10) {
                                        String quantityString = panelSearchActivity.getResources().getQuantityString(R.plurals.panel_count, 10, 10);
                                        Toast toast = panelSearchActivity.f7961k;
                                        if (toast != null) {
                                            toast.cancel();
                                        }
                                        Toast toastMakeText = Toast.makeText(panelSearchActivity, quantityString, 0);
                                        panelSearchActivity.f7961k = toastMakeText;
                                        toastMakeText.show();
                                        bVar2.f26159q = false;
                                    }
                                    List<yj.b> listUnmodifiableList = Collections.unmodifiableList(panelSearchActivity.f7975z);
                                    ArrayList arrayList = new ArrayList();
                                    for (yj.b bVar3 : listUnmodifiableList) {
                                        if (bVar3.f26159q) {
                                            arrayList.add(bVar3);
                                        }
                                    }
                                    tm.a.v0(panelSearchActivity.getBaseContext(), arrayList);
                                    k9.c.w0(panelSearchActivity.getBaseContext(), arrayList);
                                    panelSearchActivity.f7966p.notifyDataSetChanged();
                                } else {
                                    Log.i("Edge.PanelSearchActivity", "setEdgePanelChecked : checked count is 1 or less");
                                }
                            }
                        }
                    } else {
                        int i18 = message.arg1;
                        ComponentName componentName2 = (ComponentName) message.obj;
                        try {
                            Intent intent2 = new Intent();
                            intent2.setComponent(componentName2);
                            if (zn.a.f26462n == null) {
                                zn.a.f26462n = new bk.a(1);
                            }
                            bk.a aVar4 = zn.a.f26462n;
                            UserHandle userHandleForUid3 = UserHandle.getUserHandleForUid(i18);
                            aVar4.getClass();
                            aVar4.invokeNormalMethod(panelSearchActivity, "startActivityAsUser", new Class[]{Intent.class, UserHandle.class}, intent2, userHandleForUid3);
                        } catch (ActivityNotFoundException e10) {
                            e10.printStackTrace();
                            return;
                        }
                    }
                }
                break;
            case 7:
            default:
                super.handleMessage(message);
                break;
            case 8:
                super.handleMessage(message);
                CocktailBarIndicatorView cocktailBarIndicatorView = (CocktailBarIndicatorView) weakReference.get();
                int i19 = message.what;
                if (i19 != 0) {
                    if (i19 == 3 && cocktailBarIndicatorView != null) {
                        ValueAnimator valueAnimator = cocktailBarIndicatorView.f8091h;
                        if (valueAnimator != null) {
                            valueAnimator.cancel();
                            cocktailBarIndicatorView.f8091h = null;
                        }
                        ValueAnimator valueAnimatorOfFloat = ValueAnimator.ofFloat(1.0f, 0.0f);
                        cocktailBarIndicatorView.f8091h = valueAnimatorOfFloat;
                        valueAnimatorOfFloat.addUpdateListener(new al.c(cocktailBarIndicatorView, i6));
                        cocktailBarIndicatorView.f8091h.addListener(new r3.o(5, cocktailBarIndicatorView, cocktailBarIndicatorView));
                        cocktailBarIndicatorView.f8091h.setDuration(100L);
                        cocktailBarIndicatorView.f8091h.start();
                    }
                } else if (cocktailBarIndicatorView != null) {
                    CocktailBarIndicatorView.a(cocktailBarIndicatorView, ((Integer) message.obj).intValue());
                }
                break;
            case 9:
                super.handleMessage(message);
                CocktailSettingView cocktailSettingView = (CocktailSettingView) weakReference.get();
                if (cocktailSettingView != null && message.what == 0) {
                    ValueAnimator valueAnimator2 = cocktailSettingView.f8097j;
                    if (valueAnimator2 != null) {
                        valueAnimator2.cancel();
                        cocktailSettingView.f8097j = null;
                    }
                    ValueAnimator valueAnimatorOfFloat2 = ValueAnimator.ofFloat(1.0f, 0.0f);
                    cocktailSettingView.f8097j = valueAnimatorOfFloat2;
                    int i20 = 14;
                    valueAnimatorOfFloat2.addUpdateListener(new a7.g(i20, cocktailSettingView));
                    cocktailSettingView.f8097j.addListener(new androidx.appcompat.widget.e(i20, cocktailSettingView));
                    cocktailSettingView.f8097j.setDuration(100L);
                    cocktailSettingView.f8097j.start();
                }
                break;
        }
    }

    public l(bl.c cVar) {
        this.f10025b = new WeakReference(cVar);
    }

    public l(ReorderPanels reorderPanels) {
        this.f10025b = new WeakReference(reorderPanels);
    }

    public l(DialogInterface dialogInterface) {
        this.f10025b = new WeakReference(dialogInterface);
    }

    public l(com.samsung.app.honeyspace.edge.backup.b bVar) {
        this.f10025b = new WeakReference(bVar);
    }

    public l(CocktailBarIndicatorView cocktailBarIndicatorView) {
        this.f10025b = new WeakReference(cocktailBarIndicatorView);
    }

    public l(CocktailBarService cocktailBarService) {
        this.f10025b = new WeakReference(cocktailBarService);
    }

    public l(PanelSearchActivity panelSearchActivity) {
        this.f10025b = new WeakReference(panelSearchActivity);
    }

    public l(EdgePanels edgePanels) {
        this.f10025b = new WeakReference(edgePanels);
    }

    public l(NestedScrollView nestedScrollView) {
        this.f10025b = new WeakReference(nestedScrollView);
    }
}
