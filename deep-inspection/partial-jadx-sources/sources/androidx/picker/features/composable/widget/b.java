package androidx.picker.features.composable.widget;

import a7.i;
import android.animation.ValueAnimator;
import android.content.Context;
import android.graphics.PointF;
import android.graphics.Rect;
import android.graphics.RectF;
import android.view.MotionEvent;
import android.view.View;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.ui.window.PanelWindowKt;
import com.honeyspace.common.utils.SearcleData;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.ui.common.iconview.IconView;
import com.honeyspace.ui.common.tips.TaskbarRecentTips;
import com.honeyspace.ui.common.tips.TaskbarTips;
import com.honeyspace.ui.common.util.InputMethodManagerHelper;
import com.honeyspace.ui.common.util.TaskbarUtil;
import com.honeyspace.ui.common.widget.HoneyAppWidgetHostView;
import com.honeyspace.ui.honeypots.taskbar.viewmodel.TaskbarViewModel;
import gi.k;
import gl.q;
import hc.l2;
import hc.m2;
import hc.v2;
import i4.e;
import ic.w;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.Job;
import kotlinx.coroutines.flow.MutableStateFlow;
import qk.n;
import yc.g;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class b implements View.OnTouchListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f2303e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Object f2304h;

    public /* synthetic */ b(int i6, Object obj) {
        this.f2303e = i6;
        this.f2304h = obj;
    }

    /* JADX WARN: Code duplicated, block: B:30:0x00b8  */
    /* JADX WARN: Code duplicated, block: B:85:0x01e5  */
    /* JADX WARN: Code duplicated, block: B:87:0x01e9  */
    /* JADX WARN: Code duplicated, block: B:88:0x01ee  */
    /* JADX WARN: Code duplicated, block: B:90:0x01f1  */
    @Override // android.view.View.OnTouchListener
    public final boolean onTouch(View view, MotionEvent motionEvent) {
        boolean zContains;
        Job job;
        boolean zIsActive;
        boolean z2;
        switch (this.f2303e) {
            case 0:
                return ComposableAllAppSwitchViewHolder.m23bindData$lambda3((ComposableAllAppSwitchViewHolder) this.f2304h, view, motionEvent);
            case 1:
                i iVar = (i) this.f2304h;
                iVar.getClass();
                if (motionEvent.getAction() == 1) {
                    long jCurrentTimeMillis = System.currentTimeMillis() - iVar.f180l;
                    if (jCurrentTimeMillis < 0 || jCurrentTimeMillis > 300) {
                        iVar.f178j = false;
                    }
                    iVar.u();
                    iVar.f178j = true;
                    iVar.f180l = System.currentTimeMillis();
                }
                return false;
            case 2:
                return PanelWindowKt.setOutSideTouchListener$lambda$0((um.a) this.f2304h, view, motionEvent);
            case 3:
                return TaskbarRecentTips.customView$lambda$2$lambda$1$lambda$0((TaskbarRecentTips) this.f2304h, view, motionEvent);
            case 4:
                return TaskbarTips.lambda$3$lambda$2((TaskbarTips) this.f2304h, view, motionEvent);
            case 5:
                return HoneyAppWidgetHostView.addView$lambda$4$lambda$3((HoneyAppWidgetHostView) this.f2304h, view, motionEvent);
            case 6:
                m2 m2Var = (m2) this.f2304h;
                k.m(m2Var, "this$0");
                int rawX = (int) motionEvent.getRawX();
                int rawY = (int) motionEvent.getRawY();
                if (motionEvent.getAction() == 4 && !m2Var.b(rawX, rawY)) {
                    synchronized (m2Var.f13409p) {
                        Rect rect = m2Var.f13406m;
                        if (rect != null) {
                            zContains = rect.contains(rawX, rawY);
                            LogTagBuildersKt.info(m2Var, "[AERO] isInsideHoveredIcon mHoveredIconRect=" + m2Var.f13406m);
                            LogTagBuildersKt.info(m2Var, "[AERO] isInsideHoveredIcon x=" + rawX + ", y=" + rawY + " result=" + zContains);
                        } else {
                            zContains = false;
                        }
                        break;
                    }
                    if (!zContains) {
                        ec.i iVar2 = m2Var.f13408o;
                        if (iVar2 == null) {
                            k.Z("binding");
                            throw null;
                        }
                        View root = iVar2.getRoot();
                        k.l(root, "binding.root");
                        BuildersKt__Builders_commonKt.launch$default(ViewExtensionKt.getViewScope(root), null, null, new l2(m2Var, view, null), 3, null);
                    }
                }
                return false;
            case 7:
                v2 v2Var = (v2) this.f2304h;
                k.m(v2Var, "this$0");
                int action = motionEvent.getAction();
                w wVar = v2Var.f13535r;
                if (action == 0) {
                    if (motionEvent.getButtonState() == 2) {
                        wVar.f14296m = true;
                        return true;
                    }
                    k.l(view, "view");
                    wVar.c(view, motionEvent);
                } else if (action == 1) {
                    boolean z3 = wVar.f14296m;
                    wVar.b();
                    if (z3) {
                        k.l(view, "view");
                        Object tag = view.getTag();
                        k.k(tag, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.runningtasks.domain.model.RunningTaskItem");
                        v2Var.b(view, (g) tag);
                        return true;
                    }
                } else {
                    if (action == 2) {
                        if (wVar.a(motionEvent.getRawX(), motionEvent.getRawY())) {
                            job = wVar.f14293j;
                            if (job != null) {
                                zIsActive = job.isActive();
                            } else {
                                zIsActive = false;
                            }
                            if (zIsActive) {
                                LogTagBuildersKt.info(v2Var, "startDrag for ACTION_MOVE");
                                wVar.b();
                                Object tag2 = view.getTag();
                                k.k(tag2, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.runningtasks.domain.model.RunningTaskItem");
                                v2Var.f13525h.close();
                                v2Var.a(view, (g) tag2);
                            }
                        } else {
                            k.k(view, "null cannot be cast to non-null type com.honeyspace.ui.common.iconview.IconView");
                            IconView iconView = (IconView) view;
                            float rawX2 = motionEvent.getRawX();
                            float rawY2 = motionEvent.getRawY();
                            int[] iArr = new int[2];
                            iconView.getLocationOnScreen(iArr);
                            int i6 = iArr[0];
                            int i10 = iArr[1];
                            int width = iconView.getWidth() + i6;
                            int height = iconView.getHeight() + i10;
                            boolean z9 = rawX2 < ((float) i6) || rawX2 > ((float) width) || rawY2 < ((float) i10) || rawY2 > ((float) height);
                            StringBuilder sb2 = new StringBuilder("checkItemViewTouchInvalid ");
                            sb2.append(rawX2);
                            sb2.append(" ");
                            sb2.append(rawY2);
                            sb2.append(" ");
                            e.u(sb2, i6, " ", width, " ");
                            e.u(sb2, i10, " ", height, " return ");
                            sb2.append(z9);
                            LogTagBuildersKt.info(v2Var, sb2.toString());
                            if (z9) {
                                job = wVar.f14293j;
                                if (job != null) {
                                    zIsActive = job.isActive();
                                } else {
                                    zIsActive = false;
                                }
                                if (zIsActive) {
                                    LogTagBuildersKt.info(v2Var, "startDrag for ACTION_MOVE");
                                    wVar.b();
                                    Object tag3 = view.getTag();
                                    k.k(tag3, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.runningtasks.domain.model.RunningTaskItem");
                                    v2Var.f13525h.close();
                                    v2Var.a(view, (g) tag3);
                                }
                            }
                        }
                        LogTagBuildersKt.info(v2Var, "ACTION_MOVE checkThreshold false");
                        return true;
                    }
                    if (action == 3) {
                        LogTagBuildersKt.info(v2Var, "startDrag for ACTION_CANCEL");
                        wVar.b();
                    }
                }
                return false;
            case 8:
                View view2 = (View) this.f2304h;
                k.m(view2, "$this_setTouchListenerForKeyboardHide");
                InputMethodManagerHelper inputMethodManagerHelper = InputMethodManagerHelper.INSTANCE;
                Context context = view2.getContext();
                k.l(context, "context");
                k.l(view, "view");
                inputMethodManagerHelper.dismissKeyboard(context, view);
                return false;
            case 9:
                PointF pointF = (PointF) this.f2304h;
                k.m(pointF, "$pointF");
                if (motionEvent.getAction() == 0) {
                    pointF.x = motionEvent.getRawX();
                    pointF.y = motionEvent.getRawY();
                }
                return false;
            case 10:
                yd.b bVar = (yd.b) this.f2304h;
                k.m(bVar, "this$0");
                k.l(motionEvent, "event");
                TaskbarViewModel taskbarViewModel = bVar.f26093i;
                if (((Number) taskbarViewModel.K.getValue()).intValue() == 1 && ((Number) taskbarViewModel.f0.getValue()).intValue() == 1 && !((Boolean) taskbarViewModel.f7259p.getValue()).booleanValue()) {
                    float rawX3 = motionEvent.getRawX();
                    RectF value = SearcleData.Companion.getRegion().getValue();
                    if (!((TaskbarUtil) ((q) bVar.f26096l).B1.get()).getSearcleAvailable().getValue().booleanValue()) {
                        z2 = false;
                    } else if (rawX3 <= value.right && value.left <= rawX3) {
                        z2 = true;
                    } else {
                        z2 = false;
                    }
                    if (!z2) {
                        if (((Boolean) taskbarViewModel.Z.getValue()).booleanValue()) {
                            if (bVar.d()) {
                                bVar.f26092h.f23794q.c(motionEvent);
                            }
                        } else if (bVar.d()) {
                            int action2 = motionEvent.getAction();
                            ValueAnimator valueAnimator = bVar.f26083p;
                            if (action2 == 0) {
                                valueAnimator.start();
                            } else if (motionEvent.getAction() == 1 || motionEvent.getAction() == 3) {
                                valueAnimator.reverse();
                            }
                        }
                        int action3 = motionEvent.getAction();
                        MutableStateFlow mutableStateFlow = bVar.w;
                        if (action3 == 0) {
                            mutableStateFlow.setValue(Boolean.TRUE);
                        } else if (action3 == 1 || action3 == 3) {
                            mutableStateFlow.setValue(Boolean.FALSE);
                        }
                    }
                }
                return false;
            case 11:
                yi.i iVar3 = (yi.i) this.f2304h;
                k.m(iVar3, "this$0");
                if (motionEvent.getAction() == 1) {
                    iVar3.n().x0();
                }
                return true;
            case 12:
                oj.g gVar = (oj.g) this.f2304h;
                k.m(gVar, "this$0");
                InputMethodManagerHelper inputMethodManagerHelper2 = InputMethodManagerHelper.INSTANCE;
                Context context2 = gVar.getContext();
                k.l(view, "v");
                inputMethodManagerHelper2.dismissKeyboard(context2, view);
                return false;
            default:
                n nVar = (n) this.f2304h;
                k.m(nVar, "this$0");
                if (k.d(nVar.b().w.getValue(), Boolean.TRUE)) {
                    InputMethodManagerHelper inputMethodManagerHelper3 = InputMethodManagerHelper.INSTANCE;
                    Context context3 = nVar.getContext();
                    k.l(view, "view");
                    inputMethodManagerHelper3.dismissKeyboard(context3, view);
                }
                return false;
        }
    }
}
