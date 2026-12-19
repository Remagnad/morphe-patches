package com.samsung.app.honeyspace.edge.controller.blur;

import android.content.Context;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.os.Message;
import android.util.Log;
import android.view.View;
import cl.d;
import com.sec.android.app.launcher.R;
import gk.a;
import hk.j;
import hk.y;

/* JADX INFO: loaded from: classes2.dex */
public class RealtimeBlurController extends BlurController {
    private static final int BLUR_ALPHA_DELAY_MS = 10;
    private static final String BLUR_ALPHA_KEY = "blur_alpha_key";
    public static final String TAG = "Edge.RealtimeBlurController";
    private final Handler mBlurAlphaHandler;

    public static class BlurAlphaHandler extends a {
        public BlurAlphaHandler(Looper looper) {
            super(looper);
        }

        @Override // gk.a
        public void handleMessageWithTrace(Message message) {
            d dVar = (d) message.obj;
            if (dVar != null && dVar.getRealTimeBlurEnabled()) {
                y3.d dVar2 = new y3.d(0);
                dVar2.c((int) (message.getData().getFloat(RealtimeBlurController.BLUR_ALPHA_KEY, 0.0f) * 125.0f));
                dVar2.a(dVar.getCornerRadius());
                hi.a.T0(dVar.getBlurBg(), dVar2);
            }
        }
    }

    public RealtimeBlurController(Context context) {
        super(context);
        this.mBlurAlphaHandler = new BlurAlphaHandler(Looper.getMainLooper());
    }

    @Override // com.samsung.app.honeyspace.edge.controller.blur.BlurController
    public float getDimAmount() {
        return 0.6f;
    }

    @Override // com.samsung.app.honeyspace.edge.controller.blur.BlurController
    public int getDimColor(Context context) {
        return context.getResources().getColor(R.color.cocktail_bar_dim_color, null);
    }

    @Override // com.samsung.app.honeyspace.edge.controller.blur.BlurController
    public /* bridge */ /* synthetic */ int getProgressDim(float f10) {
        return super.getProgressDim(f10);
    }

    @Override // com.samsung.app.honeyspace.edge.controller.blur.BlurController
    public void initPartialBlurView(d dVar) {
    }

    @Override // com.samsung.app.honeyspace.edge.controller.blur.BlurController
    public void onConfigurationChanged() {
    }

    @Override // com.samsung.app.honeyspace.edge.controller.blur.BlurController
    public /* bridge */ /* synthetic */ void onNightModeChanged() {
        super.onNightModeChanged();
    }

    @Override // com.samsung.app.honeyspace.edge.controller.blur.BlurController
    public void removeFullBlurBg(View view) {
        view.setVisibility(8);
        hi.a.T0(view, null);
    }

    @Override // com.samsung.app.honeyspace.edge.controller.blur.BlurController
    public void setFullBlurAlpha(View view, View view2, float f10) {
        view.setAlpha(f10);
        y3.d dVar = new y3.d(0);
        dVar.c((int) (300.0f * f10));
        dVar.b(f10, y.l(this.mContext));
        hi.a.T0(view, dVar);
    }

    @Override // com.samsung.app.honeyspace.edge.controller.blur.BlurController
    public void setFullBlurBg(View view) {
        view.setVisibility(0);
    }

    @Override // com.samsung.app.honeyspace.edge.controller.blur.BlurController
    public void setPartialBlurAlpha(d dVar, float f10) {
        int iIntValue = ((Integer) dVar.getBlurBg().getTag()).intValue();
        if (!this.mBlurAlphaHandler.hasMessages(iIntValue) || f10 == 1.0f) {
            Message messageObtainMessage = this.mBlurAlphaHandler.obtainMessage(iIntValue);
            messageObtainMessage.obj = dVar;
            Bundle bundle = new Bundle();
            bundle.putFloat(BLUR_ALPHA_KEY, f10);
            messageObtainMessage.setData(bundle);
            this.mBlurAlphaHandler.sendMessageDelayed(messageObtainMessage, 10L);
        }
    }

    @Override // com.samsung.app.honeyspace.edge.controller.blur.BlurController
    public void setPartialBlurBg(d dVar, boolean z2) {
        if (dVar.getRealTimeBlurEnabled() && !z2) {
            dVar.setRealTimeBlurEnabled(false);
            hi.a.T0(dVar.getBlurBg(), null);
            return;
        }
        if (dVar.getRealTimeBlurEnabled() || !z2) {
            return;
        }
        dVar.setRealTimeBlurEnabled(true);
        if (!j.f13891d) {
            Log.i(TAG, "setPartialBlurBg : not full window");
            return;
        }
        y3.d dVar2 = new y3.d(0);
        dVar2.c(1);
        dVar2.a(dVar.getCornerRadius());
        hi.a.T0(dVar.getBlurBg(), dVar2);
    }

    @Override // com.samsung.app.honeyspace.edge.controller.blur.BlurController
    public void updateBlurBackground(View view, View view2, boolean z2) {
        removeFullBlurBg(view);
        wk.a.e(this.mContext).u(z2);
    }
}
