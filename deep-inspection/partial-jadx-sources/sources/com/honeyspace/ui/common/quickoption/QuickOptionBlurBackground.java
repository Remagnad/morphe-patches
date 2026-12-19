package com.honeyspace.ui.common.quickoption;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Rect;
import android.graphics.drawable.BitmapDrawable;
import android.support.v4.media.e;
import android.view.SemBlurInfo;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewOutlineProvider;
import android.view.WindowManager;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.ui.window.WindowBounds;
import com.honeyspace.sdk.BackgroundUtils;
import gi.k;
import kotlin.jvm.internal.f;
import mm.d;

/* JADX INFO: loaded from: classes2.dex */
public final class QuickOptionBlurBackground extends QuickOptionBackground implements LogTag {
    private static final int BLUR_RADIUS = 95;
    public static final Companion Companion = new Companion(null);
    private final BackgroundUtils backgroundUtils;
    private View blurBg;
    private Context context;
    private Bitmap fullScreenShot;
    private int height;
    private final String tag;
    private int width;
    private final d windowBounds$delegate;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }
    }

    public QuickOptionBlurBackground(BackgroundUtils backgroundUtils) {
        k.m(backgroundUtils, "backgroundUtils");
        this.backgroundUtils = backgroundUtils;
        this.windowBounds$delegate = k.G(new QuickOptionBlurBackground$windowBounds$2(this));
        this.tag = "QuickOptionBlurBackground";
    }

    private final void apply(BitmapDrawable bitmapDrawable) {
        View view = this.blurBg;
        if (view == null) {
            k.Z("blurBg");
            throw null;
        }
        view.setClipToOutline(true);
        setBlurFilter(bitmapDrawable);
    }

    private final Bitmap getScreenShot(Rect rect, int i6, int i10) {
        Bitmap bitmap = this.fullScreenShot;
        if (bitmap == null) {
            LogTagBuildersKt.info(this, "mFullScreenShot is null");
            return null;
        }
        int height = bitmap.getHeight();
        int width = bitmap.getWidth();
        int i11 = rect.left;
        int i12 = rect.top;
        StringBuilder sbS = e.s("height : ", height, ", width:  + ", width, ", captureRect.left: ");
        i4.e.u(sbS, i11, ", captureRect.top: ", i12, ", width: ");
        sbS.append(i6);
        sbS.append(", height: ");
        sbS.append(i10);
        LogTagBuildersKt.info(this, sbS.toString());
        return Bitmap.createBitmap(bitmap, rect.left, rect.top, i6, i10);
    }

    private final WindowBounds getWindowBounds() {
        return (WindowBounds) this.windowBounds$delegate.getValue();
    }

    private final void init() {
        Context context = this.context;
        if (context == null) {
            k.Z("context");
            throw null;
        }
        Object systemService = context.getSystemService("window");
        k.k(systemService, "null cannot be cast to non-null type android.view.WindowManager");
        this.fullScreenShot = this.backgroundUtils.takeScreenshot(((WindowManager) systemService).getDefaultDisplay().getDisplayId(), 1000, true, new Rect(), getWindowBounds().getWidth(), getWindowBounds().getHeight(), false, 0, true);
    }

    private final View makeBlurBg() {
        Context context = this.context;
        if (context != null) {
            return new View(context);
        }
        k.Z("context");
        throw null;
    }

    private final void setBlurFilter(BitmapDrawable bitmapDrawable) {
        SemBlurInfo.Builder builder = new SemBlurInfo.Builder(1);
        builder.setBitmap(bitmapDrawable.getBitmap());
        builder.setRadius(95);
        View view = this.blurBg;
        if (view == null) {
            k.Z("blurBg");
            throw null;
        }
        view.semSetBlurInfo(builder.build());
        View view2 = this.blurBg;
        if (view2 != null) {
            view2.invalidate();
        } else {
            k.Z("blurBg");
            throw null;
        }
    }

    private final BitmapDrawable takeScreenShot(Rect rect) {
        Bitmap screenShot = getScreenShot(rect, rect.width(), rect.height());
        Context context = this.context;
        if (context != null) {
            return new BitmapDrawable(context.getResources(), screenShot);
        }
        k.Z("context");
        throw null;
    }

    @Override // com.honeyspace.ui.common.quickoption.QuickOptionBackground
    public void addToParentView(ViewGroup viewGroup, int i6, int i10) {
        k.m(viewGroup, "parent");
        Context context = viewGroup.getContext();
        k.l(context, "parent.context");
        this.context = context;
        if (context instanceof QuickOptionPanelWindow) {
            WindowBounds windowBounds = getWindowBounds();
            Context context2 = this.context;
            if (context2 == null) {
                k.Z("context");
                throw null;
            }
            windowBounds.update(context2);
        }
        View viewMakeBlurBg = makeBlurBg();
        this.blurBg = viewMakeBlurBg;
        if (viewMakeBlurBg == null) {
            k.Z("blurBg");
            throw null;
        }
        viewGroup.addView(viewMakeBlurBg);
        init();
        this.width = i6;
        this.height = i10;
    }

    @Override // com.honeyspace.ui.common.quickoption.QuickOptionBackground
    public void adjustCornerRadius(ViewOutlineProvider viewOutlineProvider) {
        k.m(viewOutlineProvider, "outlineProvider");
        View view = this.blurBg;
        if (view == null) {
            k.Z("blurBg");
            throw null;
        }
        view.setClipToOutline(true);
        View view2 = this.blurBg;
        if (view2 != null) {
            view2.setOutlineProvider(viewOutlineProvider);
        } else {
            k.Z("blurBg");
            throw null;
        }
    }

    @Override // com.honeyspace.ui.common.quickoption.QuickOptionBackground
    public void applyBackground(Rect rect, boolean z2) {
        k.m(rect, "rect");
        BitmapDrawable bitmapDrawableTakeScreenShot = takeScreenShot(rect);
        if (z2) {
            bitmapDrawableTakeScreenShot.setGravity(80);
        } else {
            bitmapDrawableTakeScreenShot.setGravity(48);
        }
        apply(bitmapDrawableTakeScreenShot);
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }
}
