package ie;

import android.animation.AnimatorSet;
import android.animation.ObjectAnimator;
import android.animation.PropertyValuesHolder;
import android.content.Context;
import android.graphics.PointF;
import android.graphics.RectF;
import android.util.AttributeSet;
import android.util.Property;
import android.view.KeyEvent;
import android.view.MotionEvent;
import android.view.View;
import androidx.recyclerview.widget.GridLayoutManager;
import androidx.recyclerview.widget.t2;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.ui.common.ModelFeature;
import com.honeyspace.ui.common.taskChangerLayout.RecentStyler;
import com.honeyspace.ui.common.taskScene.TaskSceneExtensionKt;
import com.honeyspace.ui.common.util.RangeMapperUtils;
import com.honeyspace.ui.honeypots.tasklist.presentation.TaskView;
import kotlinx.coroutines.flow.MutableStateFlow;

/* JADX INFO: loaded from: classes2.dex */
public final class x extends f {

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public static final /* synthetic */ int f14513z = 0;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public View f14514v;
    public final RectF w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public final RectF f14515x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public int f14516y;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public x(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        gi.k.m(context, "context");
        this.w = new RectF();
        this.f14515x = new RectF();
        RecentStyler styler = getStyler();
        styler.collectRecentStyleChange(styler.getRecent(), ViewExtensionKt.getViewScope(this), new v(this));
    }

    @Override // ie.f
    public final void A(int i6, int i10) {
        invalidateItemDecorations();
    }

    public final boolean B(int i6, int i10, boolean z2) {
        View view;
        androidx.recyclerview.widget.k1 adapter = getAdapter();
        int itemCount = adapter != null ? adapter.getItemCount() : 0;
        if (itemCount == 0) {
            return false;
        }
        View focusedChild = getFocusedChild();
        gi.k.l(focusedChild, "focusedChild");
        if (focusedChild instanceof TaskView) {
            this.f14516y = getChildAdapterPosition(focusedChild);
        }
        int i11 = this.f14516y + i6;
        if (!z2 && (i11 < 0 || i11 >= itemCount)) {
            return i10 == 21 || i10 == 22 || i10 == 61;
        }
        if (i10 != 19) {
            if (i10 == 20 && i11 % 2 == 0) {
                return false;
            }
        } else if (i11 % 2 == 1) {
            return false;
        }
        int i12 = (i11 + itemCount) % itemCount;
        if (i12 == 0 && z2) {
            androidx.recyclerview.widget.x1 layoutManager = getLayoutManager();
            GridLayoutManager gridLayoutManager = layoutManager instanceof GridLayoutManager ? (GridLayoutManager) layoutManager : null;
            if (gridLayoutManager != null) {
                gridLayoutManager.k1(0, -1);
            }
            post(new q0.n(i12, 6, this));
        } else {
            seslSnapScrollToPosition(i12);
            t2 t2VarFindViewHolderForLayoutPosition = findViewHolderForLayoutPosition(i12);
            if (t2VarFindViewHolderForLayoutPosition != null && (view = t2VarFindViewHolderForLayoutPosition.itemView) != null) {
                view.requestFocus();
            }
        }
        this.f14516y = i12;
        return true;
    }

    @Override // ie.f, qe.b
    public final void a(View view) {
        gi.k.m(view, "targetView");
        this.f14514v = view;
    }

    @Override // ie.f, qe.b
    public final void b(float f10) {
        View view = this.f14514v;
        TaskView taskView = view instanceof TaskView ? (TaskView) view : null;
        if (taskView != null) {
            taskView.setLaunchScale(RangeMapperUtils.INSTANCE.mapRange(f10, new PointF(1.0f, 1.0f), getStyler().getRecent().getValue().getSceneFullyScale()));
            RectF rectF = this.w;
            float fCenterX = rectF.centerX();
            RectF rectF2 = this.f14515x;
            taskView.setTranslationX((fCenterX - rectF2.centerX()) * f10);
            taskView.setTranslationY((rectF.centerY() - rectF2.centerY()) * f10);
        }
    }

    @Override // ie.v0
    public final void c(boolean z2) {
        if (!z2) {
            f.j(this, 1, 1);
        } else {
            scrollToPosition(0);
            post(new com.honeyspace.ui.common.widget.a(11, this));
        }
    }

    /* JADX WARN: Code duplicated, block: B:42:0x0093  */
    @Override // androidx.recyclerview.widget.RecyclerView, android.view.ViewGroup, android.view.View
    public final boolean dispatchKeyEvent(KeyEvent keyEvent) {
        boolean z2;
        gi.k.m(keyEvent, "event");
        if (keyEvent.getAction() != 0) {
            return super.dispatchKeyEvent(keyEvent);
        }
        if (!(getFocusedChild() instanceof TaskView) && keyEvent.getKeyCode() != 61) {
            return super.dispatchKeyEvent(keyEvent);
        }
        int keyCode = keyEvent.getKeyCode();
        if (keyCode == 61) {
            if (isInTouchMode()) {
                requestFocusFromTouch();
            }
            return B(keyEvent.isShiftPressed() ? -1 : 1, 61, keyEvent.isAltPressed());
        }
        if (keyCode == 66) {
            View focusedChild = getFocusedChild();
            gi.k.l(focusedChild, "focusedChild");
            if (!(focusedChild instanceof TaskView)) {
                return false;
            }
            TaskView taskView = (TaskView) focusedChild;
            if (taskView.getIconView().hasFocus()) {
                taskView.getIconView().performClick();
                return true;
            }
            TaskView.c(taskView, false, false, null, null, 15);
            return true;
        }
        switch (keyCode) {
            case 19:
            case 20:
                int keyCode2 = keyEvent.getKeyCode();
                if (keyCode2 == 19) {
                    if (getFocusedChild() instanceof TaskView) {
                        this.f14516y = indexOfChild(getFocusedChild());
                    }
                    TaskView taskViewL = l(this.f14516y);
                    if (taskViewL == null || taskViewL.getIconView().hasFocus()) {
                        z2 = false;
                    } else {
                        taskViewL.getIconView().requestFocus();
                        z2 = true;
                    }
                } else {
                    TaskView taskViewL2 = l(this.f14516y);
                    if (taskViewL2 == null || !taskViewL2.getIconView().hasFocus()) {
                        z2 = false;
                    } else {
                        taskViewL2.requestFocus();
                        z2 = true;
                    }
                }
                if (z2) {
                    return true;
                }
                return B(keyCode2 == 20 ? 1 : -1, keyCode2, false);
            case 21:
            case 22:
                int keyCode3 = keyEvent.getKeyCode();
                return B(this.f14358t ^ (keyCode3 == 21) ? 2 : -2, keyCode3, false);
            default:
                return false;
        }
    }

    @Override // ie.f, androidx.recyclerview.widget.RecyclerView, android.view.ViewGroup, android.view.View
    public final boolean dispatchTouchEvent(MotionEvent motionEvent) {
        gi.k.m(motionEvent, "event");
        if (motionEvent.getAction() == 0) {
            View viewFindChildViewUnder = findChildViewUnder(motionEvent.getX(), motionEvent.getY());
            if (!gi.k.d(this.f14514v, viewFindChildViewUnder)) {
                View view = this.f14514v;
                if (view != null) {
                    view.setTranslationZ(0.0f);
                }
                b(0.0f);
            }
            this.f14514v = viewFindChildViewUnder;
            if (viewFindChildViewUnder != null) {
                viewFindChildViewUnder.setTranslationZ(Float.MAX_VALUE);
                this.f14515x.set(viewFindChildViewUnder.getLeft(), viewFindChildViewUnder.getTop(), viewFindChildViewUnder.getRight(), viewFindChildViewUnder.getBottom());
            }
            RecentStyler.RecentStyleData value = getStyler().getRecent().getValue();
            this.w.set(0.0f, (-value.getSceneTopMargin()) * value.getSceneFullyScale().y, getMeasuredWidth(), getMeasuredHeight());
        }
        return super.dispatchTouchEvent(motionEvent);
    }

    @Override // ie.f
    public final AnimatorSet k(boolean z2, um.a aVar) {
        float f10;
        gi.k.m(aVar, "endCallback");
        setAlpha(0.0f);
        if (this.f14358t) {
            re.b bVar = re.b.f21652f;
            if (bVar == null) {
                gi.k.Z("instance");
                throw null;
            }
            f10 = bVar.f21655c;
        } else {
            re.b bVar2 = re.b.f21652f;
            if (bVar2 == null) {
                gi.k.Z("instance");
                throw null;
            }
            f10 = -bVar2.f21655c;
        }
        setTranslationX(f10);
        AnimatorSet animatorSet = new AnimatorSet();
        int i6 = 1;
        ObjectAnimator objectAnimatorOfPropertyValuesHolder = ObjectAnimator.ofPropertyValuesHolder(this, PropertyValuesHolder.ofFloat((Property<?, Float>) View.ALPHA, 0.0f, 1.0f));
        objectAnimatorOfPropertyValuesHolder.setInterpolator(je.b.f15500c);
        ObjectAnimator objectAnimatorOfPropertyValuesHolder2 = ObjectAnimator.ofPropertyValuesHolder(this, PropertyValuesHolder.ofFloat((Property<?, Float>) View.TRANSLATION_X, 0.0f));
        objectAnimatorOfPropertyValuesHolder2.setInterpolator(je.b.f15499b);
        animatorSet.playTogether(objectAnimatorOfPropertyValuesHolder, objectAnimatorOfPropertyValuesHolder2);
        animatorSet.setDuration(ModelFeature.Companion.isTabletModel() ? 296L : 300L);
        animatorSet.addListener(new d7.b(this, aVar, z2, i6));
        return animatorSet;
    }

    @Override // ie.f
    public final void o() {
        TaskView nextTaskView = getNextTaskView();
        if (nextTaskView != null) {
            if (nextTaskView.hasFocus() || !(getFocusedChild() instanceof TaskView)) {
                p(nextTaskView);
                return;
            }
            View focusedChild = getFocusedChild();
            gi.k.k(focusedChild, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.tasklist.presentation.TaskView");
            TaskView.c((TaskView) focusedChild, false, false, null, null, 15);
        }
    }

    @Override // ie.f
    public final void p(TaskView taskView) {
        super.p(taskView);
        if (TaskSceneExtensionKt.isRunningFreeForm(TaskSceneExtensionKt.getWindowingMode(taskView.getTasks()), true)) {
            MutableStateFlow state = HoneySharedDataKt.getState(getTaskListViewModel().f7325k, "IsNewDex");
            if (state != null && ((Boolean) state.getValue()).booleanValue()) {
                getTaskListViewModel().q(0, false);
            }
        }
        TaskView.c(taskView, false, false, null, null, 15);
    }

    @Override // ie.f
    public final boolean s(int i6) {
        androidx.recyclerview.widget.x1 layoutManager = getLayoutManager();
        GridLayoutManager gridLayoutManager = layoutManager instanceof GridLayoutManager ? (GridLayoutManager) layoutManager : null;
        if (gridLayoutManager == null) {
            return false;
        }
        View viewX0 = gridLayoutManager.X0(0, gridLayoutManager.A(), true, false);
        return i6 > gridLayoutManager.U0() || i6 < (viewX0 == null ? -1 : androidx.recyclerview.widget.x1.K(viewX0));
    }

    @Override // ie.f
    public final void t(Context context) {
        gi.k.m(context, "context");
        setSnapScrollHelper(null);
    }

    @Override // ie.f
    public final void u() {
        super.u();
        this.f14514v = null;
    }

    @Override // ie.f
    public final void x() {
        if (getLayoutManager() instanceof GridLayoutManager) {
            androidx.recyclerview.widget.x1 layoutManager = getLayoutManager();
            gi.k.k(layoutManager, "null cannot be cast to non-null type androidx.recyclerview.widget.GridLayoutManager");
            int iT0 = ((GridLayoutManager) layoutManager).T0() - 1;
            if (iT0 < 0) {
                iT0 = 0;
            }
            seslSnapScrollToPosition(iT0);
        }
    }

    @Override // ie.f
    public final void y() {
        if (getLayoutManager() instanceof GridLayoutManager) {
            androidx.recyclerview.widget.x1 layoutManager = getLayoutManager();
            gi.k.k(layoutManager, "null cannot be cast to non-null type androidx.recyclerview.widget.GridLayoutManager");
            GridLayoutManager gridLayoutManager = (GridLayoutManager) layoutManager;
            int iU0 = gridLayoutManager.U0() + 1;
            int iD = gridLayoutManager.D() - 1;
            if (iU0 > iD) {
                iU0 = iD;
            }
            seslSnapScrollToPosition(iU0);
        }
    }
}
