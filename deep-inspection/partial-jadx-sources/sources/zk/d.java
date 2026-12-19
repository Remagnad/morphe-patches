package zk;

import android.content.Context;
import android.util.Log;
import android.util.SparseIntArray;
import android.view.MotionEvent;
import com.samsung.android.sdk.cover.ScoverState;
import hk.y;

/* JADX INFO: loaded from: classes2.dex */
public final class d extends w0.h {

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ g f26423i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public d(g gVar) {
        super(gVar);
        this.f26423i = gVar;
    }

    @Override // w0.h
    public final int h(MotionEvent motionEvent) {
        boolean zA;
        g gVar = this.f26423i;
        int i6 = gVar.f26430b;
        if (i6 != 0) {
            return i6;
        }
        c cVar = gVar.f26435g;
        switch (cVar.f26422k) {
            case 0:
                zA = cVar.a(motionEvent.getRawX(), cVar.f(motionEvent));
                break;
            default:
                zA = cVar.a(motionEvent.getRawX(), cVar.f(motionEvent));
                break;
        }
        if (zA) {
            c cVar2 = gVar.f26435g;
            if (cVar2.f26417f * ((float) 1) < cVar2.f26418g) {
                Log.i("Edge.CocktailBarGestureDetector", "GestureStateActionIdle swipeDetector Revolving Block By Scroll");
            } else {
                Context context = gVar.f26432d;
                if (!(wk.a.f(context).f25105e == 1) && !gVar.f26435g.h()) {
                    gVar.f26430b = 6;
                    return 6;
                }
                gVar.f26430b = 1;
                e eVar = new e(gVar);
                gVar.f26431c = eVar;
                eVar.n(motionEvent);
                wk.a.f(context).g(true);
            }
        }
        return gVar.f26430b;
    }

    @Override // w0.h
    public final int i(MotionEvent motionEvent) {
        g gVar = this.f26423i;
        int i6 = gVar.f26430b;
        if (i6 != 0) {
            return i6;
        }
        c cVar = gVar.f26435g;
        cVar.getClass();
        if (!(cVar.f26417f > ((float) ((int) (((float) (motionEvent.getToolType(motionEvent.getActionIndex()) == 2 ? g.f26426l : g.f26425k)) * 0.7f))))) {
            Log.i("Edge.CocktailBarGestureDetector", "GestureStateActionIdle swipeDetector none gesture");
            return 0;
        }
        c cVar2 = gVar.f26435g;
        float f10 = cVar2.f26416e;
        Context context = cVar2.f26421j.f26432d;
        SparseIntArray sparseIntArray = y.f13924a;
        int i10 = context.getResources().getDisplayMetrics().heightPixels;
        Log.i("Edge.ResourceUtils", " device height : " + i10 + "  naviHeight : 0");
        if (f10 > ((float) i10)) {
            Log.i("Edge.CocktailBarGestureDetector", "GestureStateActionIdle Moving Block By Navigation Bar");
            return 10;
        }
        c cVar3 = gVar.f26435g;
        cVar3.getClass();
        if (!(cVar3.f26417f * ((float) ((motionEvent.getAction() & ScoverState.TYPE_NFC_SMART_COVER) != 2 ? 3 : 2)) < cVar3.f26418g)) {
            return 5;
        }
        Log.i("Edge.CocktailBarGestureDetector", "GestureStateActionIdle Moving Block By Scroll");
        return 4;
    }
}
