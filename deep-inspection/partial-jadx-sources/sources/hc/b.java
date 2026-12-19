package hc;

import android.content.Context;
import android.graphics.Rect;
import android.view.MotionEvent;
import android.view.View;
import androidx.lifecycle.MutableLiveData;
import com.honeyspace.common.data.PanelState;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.sdk.quickoption.QuickOptionUtil;
import com.honeyspace.sdk.source.entity.IconItem;
import com.honeyspace.ui.honeypots.hotseat.presentation.MoreTaskRecyclerView;
import com.sec.android.app.launcher.R;
import java.util.concurrent.CancellationException;
import kotlinx.coroutines.Job;

/* JADX INFO: loaded from: classes2.dex */
public final class b implements View.OnHoverListener, LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final cc.c f13202e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final QuickOptionUtil f13203h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final Context f13204i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final String f13205j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public Rect f13206k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final Object f13207l;

    public b(cc.c cVar, QuickOptionUtil quickOptionUtil, Context context) {
        gi.k.m(cVar, "previewPresenter");
        gi.k.m(quickOptionUtil, "quickOptionUtil");
        gi.k.m(context, "context");
        this.f13202e = cVar;
        this.f13203h = quickOptionUtil;
        this.f13204i = context;
        this.f13205j = "DockedTaskbarHoverOperator";
        this.f13207l = new Object();
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f13205j;
    }

    @Override // android.view.View.OnHoverListener
    public final boolean onHover(View view, MotionEvent motionEvent) {
        boolean zContains;
        IconItem iconItemB;
        MutableLiveData<CharSequence> label;
        gi.k.m(view, "view");
        gi.k.m(motionEvent, "event");
        Object tag = view.getTag();
        CharSequence value = null;
        fc.i iVar = tag instanceof fc.i ? (fc.i) tag : null;
        if (iVar != null) {
            if (!iVar.f10988h) {
                Object tag2 = view.getTag();
                fc.i iVar2 = tag2 instanceof fc.i ? (fc.i) tag2 : null;
                if (iVar2 != null && (iconItemB = iVar2.b()) != null && (label = iconItemB.getLabel()) != null) {
                    value = label.getValue();
                }
                view.setTooltipText(String.valueOf(value));
                return false;
            }
            view.setTooltipText(null);
        }
        if (!(motionEvent.isFromSource(8194) || motionEvent.getToolType(0) == 2) || this.f13203h.isQuickOptionWindowOpen()) {
            return false;
        }
        if (motionEvent.getAction() == 9 && !this.f13202e.f4501g) {
            int[] iArr = new int[2];
            view.getLocationOnScreen(iArr);
            boolean z2 = view.getParent() instanceof MoreTaskRecyclerView;
            Context context = this.f13204i;
            this.f13206k = z2 ? new Rect(iArr[0] - context.getResources().getDimensionPixelSize(R.dimen.arranged_panel_window_x_margin), iArr[1], view.getWidth() + iArr[0], view.getHeight() + iArr[1]) : new Rect(iArr[0], iArr[1] - context.getResources().getDimensionPixelSize(R.dimen.arranged_panel_window_y_margin), view.getWidth() + iArr[0], view.getHeight() + iArr[1]);
            cc.c cVar = this.f13202e;
            cVar.getClass();
            SALogging.insertEventLogDeX$default(cVar.f4496b, cVar.f4497c, "900", SALogging.Constants.Event.NEW_DEX_OPEN_MULTI_INSTANCE_SALVES_TASKBAR, 0L, null, null, 56, null);
            Job job = cVar.f4500f;
            if (job != null) {
                Job.DefaultImpls.cancel$default(job, (CancellationException) null, 1, (Object) null);
            }
            cVar.f4500f = null;
            cVar.f4499e = cVar.b(view, PanelState.OPEN);
            return false;
        }
        if (motionEvent.getAction() == 10) {
            int rawX = (int) motionEvent.getRawX();
            int rawY = (int) motionEvent.getRawY();
            synchronized (this.f13207l) {
                Rect rect = this.f13206k;
                if (rect != null) {
                    zContains = rect.contains(rawX, rawY);
                    LogTagBuildersKt.info(this, "isInsideItemRect itemViewRect=" + this.f13206k);
                    LogTagBuildersKt.info(this, "isInsideItemRect x=" + rawX + ", y=" + rawY + " result=" + zContains);
                } else {
                    zContains = false;
                }
            }
            if (!zContains) {
                cc.c cVar2 = this.f13202e;
                cVar2.getClass();
                Job job2 = cVar2.f4499e;
                if (job2 != null) {
                    Job.DefaultImpls.cancel$default(job2, (CancellationException) null, 1, (Object) null);
                }
                cVar2.f4499e = null;
                cVar2.f4500f = cVar2.a(view, 200L);
                return true;
            }
        }
        this.f13202e.f4501g = false;
        return false;
    }
}
