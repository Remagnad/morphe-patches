package w9;

import android.content.Context;
import android.content.res.Resources;
import android.graphics.Bitmap;
import android.graphics.BitmapShader;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Rect;
import android.graphics.Shader;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.LayerDrawable;
import android.media.ThumbnailUtils;
import android.net.Uri;
import android.util.Log;
import com.honeyspace.sdk.source.entity.ComponentKey;
import com.sec.android.app.launcher.R;
import gi.k;
import java.util.HashMap;
import javax.inject.Inject;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.Dispatchers;
import kotlinx.coroutines.flow.MutableStateFlow;
import kotlinx.coroutines.flow.StateFlowKt;
import mm.n;

/* JADX INFO: loaded from: classes.dex */
public final class d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final f f24942a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final HashMap f24943b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final HashMap f24944c;

    @Inject
    public d(f fVar) {
        k.m(fVar, "imageLruCache");
        this.f24942a = fVar;
        this.f24943b = new HashMap();
        this.f24944c = new HashMap();
    }

    public static MutableStateFlow a(Context context, Bitmap bitmap) {
        k.m(context, "context");
        BitmapDrawable bitmapDrawable = null;
        MutableStateFlow MutableStateFlow = StateFlowKt.MutableStateFlow(null);
        if (bitmap != null) {
            try {
                bitmapDrawable = new BitmapDrawable(context.getResources(), bitmap);
            } catch (Exception unused) {
            }
        }
        MutableStateFlow.setValue(bitmapDrawable);
        return MutableStateFlow;
    }

    /* JADX WARN: Code duplicated, block: B:27:0x0057  */
    public static MutableStateFlow b(d dVar, Context context, Uri uri, int i6, Uri uri2, boolean z2, boolean z3, int i10) {
        n nVar = null;
        Uri uri3 = (i10 & 16) != 0 ? null : uri2;
        boolean z9 = (i10 & 32) != 0 ? true : z2;
        boolean z10 = (i10 & 64) != 0 ? false : z3;
        dVar.getClass();
        HashMap map = dVar.f24944c;
        String string = uri.toString();
        k.l(string, "uri.toString()");
        String strG = g(context, string);
        Object objMutableStateFlow = map.get(strG);
        if (objMutableStateFlow == null) {
            objMutableStateFlow = StateFlowKt.MutableStateFlow(null);
            map.put(strG, objMutableStateFlow);
        }
        MutableStateFlow mutableStateFlow = (MutableStateFlow) objMutableStateFlow;
        if (z9) {
            BitmapDrawable bitmapDrawableC = dVar.c(context, uri, null);
            n nVar2 = n.f17980a;
            if (bitmapDrawableC != null) {
                mutableStateFlow.setValue(bitmapDrawableC);
            } else {
                BitmapDrawable bitmapDrawableC2 = dVar.c(context, uri3, null);
                if (bitmapDrawableC2 != null) {
                    mutableStateFlow.setValue(bitmapDrawableC2);
                } else if (nVar == null) {
                    dVar.d(context, mutableStateFlow, uri, i6, null, uri3, true, true);
                }
            }
            nVar = nVar2;
            if (nVar == null) {
                dVar.d(context, mutableStateFlow, uri, i6, null, uri3, true, true);
            }
        } else if (z10) {
            BitmapDrawable bitmapDrawableC3 = dVar.c(context, uri, null);
            if (bitmapDrawableC3 != null) {
                mutableStateFlow.setValue(bitmapDrawableC3);
            }
            dVar.d(context, mutableStateFlow, uri, i6, null, uri3, true, false);
        } else {
            dVar.d(context, mutableStateFlow, uri, i6, null, uri3, false, true);
        }
        return mutableStateFlow;
    }

    public static Drawable e(Context context, Uri uri, int i6, String str) {
        Bitmap bitmapCreateBitmap;
        Drawable bitmapDrawable = null;
        if (i6 == 4) {
            android.support.v4.media.n nVar = new android.support.v4.media.n(uri, str);
            k.m(context, "context");
            Drawable drawableD = nVar.d(context);
            if (drawableD == null) {
                bitmapCreateBitmap = null;
            } else {
                try {
                    bitmapCreateBitmap = Bitmap.createBitmap(drawableD.getIntrinsicWidth(), drawableD.getIntrinsicHeight(), Bitmap.Config.ARGB_8888);
                    Canvas canvas = new Canvas(bitmapCreateBitmap);
                    drawableD.setBounds(0, 0, canvas.getWidth(), canvas.getHeight());
                    drawableD.draw(canvas);
                } catch (Exception e3) {
                    Log.i("getBitmapFromDrawable", e3.toString());
                    bitmapCreateBitmap = null;
                }
            }
            if (bitmapCreateBitmap != null) {
                Resources resources = context.getResources();
                int width = bitmapCreateBitmap.getWidth();
                int height = bitmapCreateBitmap.getHeight();
                if (width > height) {
                    width = height;
                }
                Bitmap bitmapExtractThumbnail = ThumbnailUtils.extractThumbnail(bitmapCreateBitmap, width, width);
                Bitmap bitmapCreateBitmap2 = Bitmap.createBitmap(bitmapExtractThumbnail.getWidth(), bitmapExtractThumbnail.getHeight(), Bitmap.Config.ARGB_8888);
                Paint paint = new Paint();
                paint.setAntiAlias(true);
                Shader.TileMode tileMode = Shader.TileMode.CLAMP;
                paint.setShader(new BitmapShader(bitmapCreateBitmap, tileMode, tileMode));
                int height2 = bitmapCreateBitmap2.getHeight();
                int width2 = bitmapCreateBitmap2.getWidth();
                Rect rect = new Rect(0, 0, width2, height2);
                float fHeight = rect.height() / 2.0f;
                float fWidth = rect.width() / 2.0f;
                if (fHeight > fWidth) {
                    fHeight = fWidth;
                }
                new Canvas(bitmapCreateBitmap2).drawCircle(width2 / 2.0f, height2 / 2.0f, fHeight, paint);
                bitmapDrawable = new BitmapDrawable(resources, bitmapCreateBitmap2);
            }
        } else {
            if (i6 != 10) {
                return new android.support.v4.media.n(uri, str).d(context);
            }
            android.support.v4.media.n nVar2 = new android.support.v4.media.n(uri, str);
            k.m(context, "context");
            Drawable drawableD2 = nVar2.d(context);
            if (drawableD2 != null) {
                bitmapDrawable = new LayerDrawable(new Drawable[]{context.getResources().getDrawable(R.drawable.search_background_phone_result_icon, null), drawableD2});
            }
        }
        return bitmapDrawable;
    }

    public static boolean f(Context context, ComponentKey componentKey) {
        if (componentKey.getUserId() != 0) {
            context = context.semCreatePackageContextAsUser(componentKey.getPackageName(), 0, componentKey.getUser());
        }
        return context.getPackageManager().isPackageSuspended(componentKey.getPackageName());
    }

    public static String g(Context context, String str) {
        return context.getResources().getConfiguration().uiMode + "_" + str;
    }

    public final BitmapDrawable c(Context context, Uri uri, String str) {
        if (uri == null) {
            return null;
        }
        try {
            f fVar = this.f24942a;
            fVar.getClass();
            String strB = f.b(uri, str);
            Bitmap bitmap = strB != null ? (Bitmap) fVar.f24947b.b(f.a(context, strB)) : null;
            if (bitmap != null) {
                return new BitmapDrawable(context.getResources(), bitmap);
            }
        } catch (Exception unused) {
            Log.w("iconMaker", "getDrawableFromCache: error " + uri.getAuthority());
        }
        return null;
    }

    public final void d(Context context, MutableStateFlow mutableStateFlow, Uri uri, int i6, String str, Uri uri2, boolean z2, boolean z3) {
        if (z3) {
            try {
                mutableStateFlow.setValue(null);
            } catch (Exception e3) {
                Log.i("iconMaker", String.valueOf(e3.getMessage()));
                return;
            }
        }
        HashMap map = this.f24943b;
        String string = uri.toString();
        k.l(string, "uri.toString()");
        String strG = g(context, string);
        if (map.get(strG) == null) {
            map.put(strG, BuildersKt__Builders_commonKt.launch$default(CoroutineScopeKt.CoroutineScope(Dispatchers.getIO()), null, null, new c(this, context, uri, i6, str, z2, mutableStateFlow, uri2, null), 3, null));
        }
    }
}
