package i8;

import android.content.Context;
import android.graphics.Bitmap;
import android.renderscript.Allocation;
import android.renderscript.RenderScript;
import android.renderscript.ScriptIntrinsicBlur;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;

/* JADX INFO: loaded from: classes.dex */
public final class p implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f14178e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final String f14179h;

    public p(Context context) {
        gi.k.m(context, "context");
        this.f14178e = context;
        this.f14179h = "GaussianBlur";
    }

    public final Bitmap a(Bitmap bitmap) {
        try {
            RenderScript renderScriptCreate = RenderScript.create(this.f14178e);
            Bitmap bitmapCopy = bitmap.copy(Bitmap.Config.ARGB_8888, true);
            Bitmap bitmapCreateBitmap = Bitmap.createBitmap(bitmapCopy.getWidth(), bitmapCopy.getHeight(), Bitmap.Config.ARGB_8888);
            Allocation allocationCreateFromBitmap = Allocation.createFromBitmap(renderScriptCreate, bitmapCopy, Allocation.MipmapControl.MIPMAP_NONE, 2);
            Allocation allocationCreateFromBitmap2 = Allocation.createFromBitmap(renderScriptCreate, bitmapCreateBitmap);
            ScriptIntrinsicBlur scriptIntrinsicBlurCreate = ScriptIntrinsicBlur.create(renderScriptCreate, allocationCreateFromBitmap.getElement());
            scriptIntrinsicBlurCreate.setRadius(10.0f);
            scriptIntrinsicBlurCreate.setInput(allocationCreateFromBitmap);
            scriptIntrinsicBlurCreate.forEach(allocationCreateFromBitmap2);
            allocationCreateFromBitmap2.copyTo(bitmapCreateBitmap);
            renderScriptCreate.destroy();
            return bitmapCreateBitmap;
        } catch (Exception e3) {
            LogTagBuildersKt.info(this, "render failed : " + e3);
            return null;
        }
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f14179h;
    }
}
