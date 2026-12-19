package com.samsung.app.honeyspace.edge.controller.blur;

import android.app.KeyguardManager;
import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Color;
import android.graphics.Matrix;
import android.graphics.Point;
import android.graphics.Rect;
import android.graphics.drawable.BitmapDrawable;
import android.os.Handler;
import android.os.Message;
import android.util.Log;
import android.view.View;
import android.view.WindowManager;
import cl.d;
import com.samsung.android.graphics.SemGfxImageFilter;
import com.samsung.android.view.SemWindowManager;
import com.sec.android.app.launcher.R;
import hk.f;
import hk.x;
import i4.e;
import k9.a;

/* JADX INFO: loaded from: classes2.dex */
public class CapturedBlurController extends BlurController {
    private static final float BITMAP_SCALE_RATIO = 1.0f;
    private static final float BLUR_RADIUS = 80.0f;
    private static final String TAG = "Edge.CapturedBlurController";
    private Bitmap mBitmap;
    private final SemGfxImageFilter mBlurFilter;
    private BitmapDrawable mCapture;
    private final Rect mCaptureRect;
    private final Handler mHandler;
    private final Handler mPartialBlurBgHandler;
    private final SemWindowManager mSemWindowManager;
    private final Point mSizePoint;
    private boolean mVisible;
    private final WindowManager mWindowManager;
    private final Runnable runnable;

    public class PartialBlurBgHandler extends Handler {
        public /* synthetic */ PartialBlurBgHandler(CapturedBlurController capturedBlurController, int i6) {
            this();
        }

        @Override // android.os.Handler
        public void handleMessage(Message message) {
            super.handleMessage(message);
            d dVar = (d) message.obj;
            if (dVar == null) {
                return;
            }
            int iE = x.a().e();
            int iC = x.a().c();
            if (dVar.getChangablePanelWidth() != 0 && dVar.getSecurityPanelView().getVisibility() != 0) {
                iE = (int) (dVar.getChangablePanelWidth() * f.b().f13878c);
                if (!a.Z()) {
                    iC = (x.a().e() + x.a().c()) - iE;
                }
            }
            dVar.getBlurBg().setBackground(CapturedBlurController.this.createPanelBlurBG(iC, x.a().d(), iE, x.a().b()));
            dVar.getBlurBg().semSetGfxImageFilter(CapturedBlurController.this.getBlurFilter());
        }

        private PartialBlurBgHandler() {
        }
    }

    public CapturedBlurController(Context context) {
        super(context);
        this.mCaptureRect = new Rect();
        this.mSizePoint = new Point();
        this.runnable = new Runnable() { // from class: com.samsung.app.honeyspace.edge.controller.blur.CapturedBlurController.1
            @Override // java.lang.Runnable
            public void run() {
                if (CapturedBlurController.this.mVisible) {
                    CapturedBlurController.this.updateBackground();
                }
            }
        };
        this.mHandler = new Handler();
        this.mPartialBlurBgHandler = new PartialBlurBgHandler(this, 0);
        this.mWindowManager = (WindowManager) this.mContext.getSystemService("window");
        this.mSemWindowManager = SemWindowManager.getInstance();
        this.mBlurFilter = new SemGfxImageFilter();
        updateBlurRadius();
        updateScreenSize();
        this.mVisible = false;
    }

    private boolean checkValidBitmapSize(Bitmap bitmap, int i6, int i10, int i11, int i12) {
        return bitmap.getWidth() >= i6 + i11 && bitmap.getHeight() >= i10 + i12 && i6 >= 0 && i10 >= 0 && i11 >= 0 && i12 >= 0;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public BitmapDrawable createPanelBlurBG(int i6, int i10, int i11, int i12) {
        Bitmap bitmap = this.mBitmap;
        if (bitmap == null) {
            Log.v(TAG, "bitmap is null");
            return null;
        }
        int i13 = (int) ((i6 / 1.0f) + 0.5f);
        int i14 = (int) ((i10 / 1.0f) + 0.5f);
        int i15 = (int) ((i11 / 1.0f) + 0.5f);
        int i16 = (int) ((i12 / 1.0f) + 0.5f);
        if (checkValidBitmapSize(bitmap, i13, i14, i15, i16)) {
            return new BitmapDrawable(this.mContext.getResources(), Bitmap.createBitmap(this.mBitmap, i13, i14, i15, i16));
        }
        StringBuilder sb2 = new StringBuilder("Wrong bitmap size ");
        sb2.append(this.mBitmap.getWidth());
        sb2.append(" ");
        sb2.append(this.mBitmap.getHeight());
        sb2.append(" ");
        sb2.append(i13);
        sb2.append(" ");
        e.u(sb2, i14, " ", i15, " ");
        sb2.append(i16);
        Log.e(TAG, sb2.toString());
        return new BitmapDrawable(this.mContext.getResources(), this.mBitmap);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public SemGfxImageFilter getBlurFilter() {
        return this.mBlurFilter;
    }

    private float getDegreesForRotation(int i6) {
        if (i6 == 1) {
            return 270.0f;
        }
        if (i6 != 2) {
            return i6 != 3 ? 0.0f : 90.0f;
        }
        return 180.0f;
    }

    private boolean isKeyguardLocked() {
        return ((KeyguardManager) this.mContext.getSystemService("keyguard")).isKeyguardLocked();
    }

    private Bitmap rotateBitmap(Bitmap bitmap, float f10) {
        Matrix matrix = new Matrix();
        matrix.postRotate(f10);
        return Bitmap.createBitmap(bitmap, 0, 0, bitmap.getWidth(), bitmap.getHeight(), matrix, true);
    }

    private void takeScreenShot() {
        int displayId = this.mWindowManager.getDefaultDisplay().getDisplayId();
        int i6 = isKeyguardLocked() ? zn.a.D().f11237e : 2000;
        if (zn.a.w == null) {
            zn.a.w = new bk.a(16);
        }
        bk.a aVar = zn.a.w;
        SemWindowManager semWindowManager = this.mSemWindowManager;
        Rect rect = this.mCaptureRect;
        Point point = this.mSizePoint;
        int i10 = point.x;
        int i11 = point.y;
        aVar.getClass();
        Class<?> cls = Integer.TYPE;
        Class<?> cls2 = Boolean.TYPE;
        Boolean bool = Boolean.TRUE;
        Bitmap bitmap = (Bitmap) aVar.invokeNormalMethod(semWindowManager, "screenshot", new Class[]{cls, cls, cls2, Rect.class, cls, cls, cls2, cls, cls2}, Integer.valueOf(displayId), Integer.valueOf(i6), Boolean.FALSE, rect, Integer.valueOf(i10), Integer.valueOf(i11), bool, 0, bool);
        this.mBitmap = bitmap;
        if (bitmap == null) {
            Log.v(TAG, "bitmap is null");
            return;
        }
        if (this.mContext.getResources().getConfiguration().orientation == 2) {
            this.mBitmap = rotateBitmap(this.mBitmap, getDegreesForRotation(this.mWindowManager.getDefaultDisplay().getRotation()));
        }
        this.mCapture = new BitmapDrawable(this.mContext.getResources(), this.mBitmap);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void updateBackground() {
        Log.i(TAG, "updateBackground");
        takeScreenShot();
        wk.a.e(this.mContext).w(false);
        wk.a.e(this.mContext).w(true);
    }

    private void updateBlurRadius() {
        this.mBlurFilter.setBlurRadius(BLUR_RADIUS);
    }

    private void updateScreenSize() {
        Point point = new Point();
        this.mWindowManager.getDefaultDisplay().getRealSize(point);
        if (this.mContext.getResources().getConfiguration().orientation == 2) {
            Point point2 = this.mSizePoint;
            point2.x = (int) (point.y / 1.0f);
            point2.y = (int) (point.x / 1.0f);
        } else {
            Point point3 = this.mSizePoint;
            point3.x = (int) (point.x / 1.0f);
            point3.y = (int) (point.y / 1.0f);
        }
        this.mCaptureRect.set(0, 0, 0, 0);
    }

    public Bitmap getBitmap() {
        return this.mBitmap;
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
        updateScreenSize();
        this.mHandler.removeCallbacksAndMessages(null);
        if (this.mVisible) {
            this.mHandler.post(this.runnable);
        }
    }

    @Override // com.samsung.app.honeyspace.edge.controller.blur.BlurController
    public /* bridge */ /* synthetic */ void onNightModeChanged() {
        super.onNightModeChanged();
    }

    @Override // com.samsung.app.honeyspace.edge.controller.blur.BlurController
    public void removeFullBlurBg(View view) {
        hi.a.V0(view, null);
        view.setBackground(null);
        view.setVisibility(8);
    }

    @Override // com.samsung.app.honeyspace.edge.controller.blur.BlurController
    public void setFullBlurAlpha(View view, View view2, float f10) {
        view.setAlpha(f10);
        view2.setBackgroundColor(Color.argb(getProgressDim(f10), Color.red(this.mDimColor), Color.green(this.mDimColor), Color.blue(this.mDimColor)));
    }

    @Override // com.samsung.app.honeyspace.edge.controller.blur.BlurController
    public void setFullBlurBg(View view) {
        hi.a.V0(view, this.mBlurFilter);
        view.setBackground(this.mCapture);
        view.setVisibility(0);
    }

    @Override // com.samsung.app.honeyspace.edge.controller.blur.BlurController
    public void setPartialBlurAlpha(d dVar, float f10) {
        dVar.getBlurBg().setAlpha(f10);
    }

    @Override // com.samsung.app.honeyspace.edge.controller.blur.BlurController
    public void setPartialBlurBg(d dVar, boolean z2) {
        int cocktailId = dVar.getCocktail().getCocktailId();
        if (dVar.getBlurBg().getBackground() == null && z2) {
            if (!this.mPartialBlurBgHandler.hasMessages(cocktailId)) {
                Message messageObtainMessage = this.mPartialBlurBgHandler.obtainMessage(cocktailId);
                messageObtainMessage.obj = dVar;
                this.mPartialBlurBgHandler.sendMessage(messageObtainMessage);
                return;
            } else {
                Log.i(TAG, dVar.getLabel() + " already has blur bg");
                return;
            }
        }
        if (dVar.getBlurBg().getBackground() == null || z2) {
            return;
        }
        if (this.mPartialBlurBgHandler.hasMessages(cocktailId)) {
            Log.i(TAG, "removeMessages " + dVar.getLabel() + " already has blur bg");
            this.mPartialBlurBgHandler.removeMessages(cocktailId);
        }
        dVar.getBlurBg().setBackground(null);
        dVar.getBlurBg().semSetGfxImageFilter(null);
    }

    @Override // com.samsung.app.honeyspace.edge.controller.blur.BlurController
    public void updateBlurBackground(View view, View view2, boolean z2) {
        Log.i(TAG, "updateBlurBackground: " + z2 + " " + this.mVisible);
        if (this.mVisible == z2) {
            return;
        }
        if (z2) {
            if (this.mCapture == null && this.mBitmap == null) {
                takeScreenShot();
            }
            view2.setVisibility(0);
        } else {
            removeFullBlurBg(view);
            view2.setVisibility(8);
            this.mCapture = null;
            this.mBitmap = null;
        }
        this.mVisible = z2;
    }
}
