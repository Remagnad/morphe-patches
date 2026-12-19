package i4;

import a4.a0;
import a4.x;
import a4.y;
import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.ColorFilter;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.drawable.Drawable;
import android.os.Parcelable;
import android.text.TextUtils;
import android.util.Base64;
import android.view.View;
import d4.t;
import java.io.IOException;

/* JADX INFO: loaded from: classes.dex */
public final class d extends b {
    public final /* synthetic */ int C;
    public final b4.a D;
    public t E;
    public final Parcelable F;
    public final Object G;
    public final Object H;
    public Object I;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public d(x xVar, f fVar, int i6) {
        super(xVar, fVar);
        this.C = i6;
        if (i6 != 1) {
            this.D = new b4.a(3);
            this.F = new Rect();
            this.G = new Rect();
            a4.j jVar = xVar.f133e;
            this.H = jVar == null ? null : (y) jVar.f87d.get(fVar.f14039g);
            return;
        }
        super(xVar, fVar);
        this.F = new RectF();
        b4.a aVar = new b4.a();
        this.D = aVar;
        this.G = new float[8];
        this.H = new Path();
        this.I = fVar;
        aVar.setAlpha(0);
        aVar.setStyle(Paint.Style.FILL);
        aVar.setColor(fVar.f14044l);
    }

    @Override // i4.b, f4.f
    public final void e(fe.g gVar, Object obj) {
        switch (this.C) {
            case 0:
                super.e(gVar, obj);
                if (obj != a0.K) {
                    if (obj == a0.N) {
                        if (gVar != null) {
                            this.I = new t(gVar, null);
                        } else {
                            this.I = null;
                        }
                    }
                } else if (gVar != null) {
                    this.E = new t(gVar, null);
                } else {
                    this.E = null;
                }
                break;
            default:
                super.e(gVar, obj);
                if (obj == a0.K) {
                    if (gVar != null) {
                        this.E = new t(gVar, null);
                    } else {
                        this.E = null;
                    }
                }
                break;
        }
    }

    @Override // i4.b, c4.f
    public final void f(RectF rectF, Matrix matrix, boolean z2) {
        Matrix matrix2 = this.f14021n;
        switch (this.C) {
            case 0:
                super.f(rectF, matrix, z2);
                y yVar = (y) this.H;
                if (yVar != null) {
                    float fC = m4.g.c();
                    rectF.set(0.0f, 0.0f, yVar.f152a * fC, yVar.f153b * fC);
                    matrix2.mapRect(rectF);
                }
                break;
            default:
                super.f(rectF, matrix, z2);
                RectF rectF2 = (RectF) this.F;
                f fVar = (f) this.I;
                rectF2.set(0.0f, 0.0f, fVar.f14042j, fVar.f14043k);
                matrix2.mapRect(rectF2);
                rectF.set(rectF2);
                break;
        }
    }

    /* JADX WARN: Code duplicated, block: B:87:0x0145 A[PHI: r11
      0x0145: PHI (r11v2 android.graphics.Bitmap) = 
      (r11v1 android.graphics.Bitmap)
      (r11v1 android.graphics.Bitmap)
      (r11v6 android.graphics.Bitmap)
      (r11v8 android.graphics.Bitmap)
      (r11v10 android.graphics.Bitmap)
     binds: [B:35:0x0075, B:37:0x0081, B:86:0x0140, B:78:0x012c, B:57:0x00d1] A[DONT_GENERATE, DONT_INLINE]] */
    @Override // i4.b
    public final void k(Canvas canvas, Matrix matrix, int i6) {
        e4.a aVar;
        Bitmap bitmap;
        Bitmap bitmapCreateScaledBitmap;
        y yVar;
        int i10 = this.C;
        Object obj = this.G;
        b4.a aVar2 = this.D;
        Object obj2 = this.H;
        switch (i10) {
            case 0:
                d4.e eVar = (d4.e) this.I;
                x xVar = this.f14022o;
                if (eVar == null || (bitmap = (Bitmap) eVar.f()) == null) {
                    String str = this.f14023p.f14039g;
                    Bitmap bitmap2 = null;
                    if (xVar.getCallback() == null) {
                        aVar = null;
                    } else {
                        e4.a aVar3 = xVar.f139m;
                        if (aVar3 != null) {
                            Drawable.Callback callback = xVar.getCallback();
                            Context context = (callback != null && (callback instanceof View)) ? ((View) callback).getContext() : null;
                            Context context2 = aVar3.f9215a;
                            if (!((context == null && context2 == null) || context2.equals(context))) {
                                xVar.f139m = null;
                            }
                        }
                        if (xVar.f139m == null) {
                            xVar.f139m = new e4.a(xVar.getCallback(), xVar.f140n, xVar.f133e.f87d);
                        }
                        aVar = xVar.f139m;
                    }
                    if (aVar != null) {
                        String str2 = aVar.f9216b;
                        y yVar2 = (y) aVar.f9217c.get(str);
                        if (yVar2 == null) {
                            bitmap = bitmap2;
                        } else {
                            Bitmap bitmap3 = yVar2.f155d;
                            if (bitmap3 != null) {
                                bitmap = bitmap3;
                            } else {
                                BitmapFactory.Options options = new BitmapFactory.Options();
                                options.inScaled = true;
                                options.inDensity = 160;
                                String str3 = yVar2.f154c;
                                if (!str3.startsWith("data:") || str3.indexOf("base64,") <= 0) {
                                    try {
                                        if (TextUtils.isEmpty(str2)) {
                                            bitmap2 = null;
                                            try {
                                                throw new IllegalStateException("You must set an images folder before loading an image. Set it with LottieComposition#setImagesFolder or LottieDrawable#setImagesFolder");
                                            } catch (IOException e3) {
                                                e = e3;
                                            }
                                        } else {
                                            bitmap2 = null;
                                            try {
                                                Bitmap bitmapDecodeStream = BitmapFactory.decodeStream(aVar.f9215a.getAssets().open(str2 + str3), null, options);
                                                int i11 = yVar2.f152a;
                                                int i12 = yVar2.f153b;
                                                m4.f fVar = m4.g.f17430a;
                                                if (bitmapDecodeStream.getWidth() == i11 && bitmapDecodeStream.getHeight() == i12) {
                                                    bitmapCreateScaledBitmap = bitmapDecodeStream;
                                                } else {
                                                    bitmapCreateScaledBitmap = Bitmap.createScaledBitmap(bitmapDecodeStream, i11, i12, true);
                                                    bitmapDecodeStream.recycle();
                                                }
                                                synchronized (e4.a.f9214d) {
                                                    ((y) aVar.f9217c.get(str)).f155d = bitmapCreateScaledBitmap;
                                                    break;
                                                }
                                                bitmap = bitmapCreateScaledBitmap;
                                            } catch (IllegalArgumentException e10) {
                                                m4.b.c("Unable to decode image.", e10);
                                                bitmap = bitmap2;
                                            }
                                        }
                                    } catch (IOException e11) {
                                        e = e11;
                                        bitmap2 = null;
                                    }
                                    m4.b.c("Unable to open asset.", e);
                                    bitmap = bitmap2;
                                } else {
                                    try {
                                        byte[] bArrDecode = Base64.decode(str3.substring(str3.indexOf(44) + 1), 0);
                                        bitmapCreateScaledBitmap = BitmapFactory.decodeByteArray(bArrDecode, 0, bArrDecode.length, options);
                                        synchronized (e4.a.f9214d) {
                                            ((y) aVar.f9217c.get(str)).f155d = bitmapCreateScaledBitmap;
                                            break;
                                        }
                                        bitmap2 = null;
                                        bitmap = bitmapCreateScaledBitmap;
                                    } catch (IllegalArgumentException e12) {
                                        m4.b.c("data URL did not have correct base64 format.", e12);
                                        bitmap2 = null;
                                        bitmap = bitmap2;
                                    }
                                }
                            }
                        }
                    } else {
                        bitmap = bitmap2;
                    }
                    if (bitmap == null) {
                        y yVar3 = (y) obj2;
                        bitmap = yVar3 != null ? yVar3.f155d : bitmap2;
                    }
                }
                if (bitmap == null || bitmap.isRecycled() || (yVar = (y) obj2) == null) {
                    return;
                }
                float fC = m4.g.c();
                aVar2.setAlpha(i6);
                t tVar = this.E;
                if (tVar != null) {
                    aVar2.setColorFilter((ColorFilter) tVar.f());
                }
                canvas.save();
                canvas.concat(matrix);
                Rect rect = (Rect) this.F;
                rect.set(0, 0, bitmap.getWidth(), bitmap.getHeight());
                if (xVar.f143q) {
                    ((Rect) obj).set(0, 0, (int) (yVar.f152a * fC), (int) (yVar.f153b * fC));
                } else {
                    ((Rect) obj).set(0, 0, (int) (bitmap.getWidth() * fC), (int) (bitmap.getHeight() * fC));
                }
                canvas.drawBitmap(bitmap, rect, (Rect) obj, aVar2);
                canvas.restore();
                return;
            default:
                int iAlpha = Color.alpha(((f) this.I).f14044l);
                if (iAlpha == 0) {
                    return;
                }
                d4.e eVar2 = this.w.f8329j;
                int iIntValue = (int) ((((iAlpha / 255.0f) * (eVar2 == null ? 100 : ((Integer) eVar2.f()).intValue())) / 100.0f) * (i6 / 255.0f) * 255.0f);
                aVar2.setAlpha(iIntValue);
                t tVar2 = this.E;
                if (tVar2 != null) {
                    aVar2.setColorFilter((ColorFilter) tVar2.f());
                }
                if (iIntValue > 0) {
                    float[] fArr = (float[]) obj;
                    fArr[0] = 0.0f;
                    fArr[1] = 0.0f;
                    f fVar2 = (f) this.I;
                    float f10 = fVar2.f14042j;
                    fArr[2] = f10;
                    fArr[3] = 0.0f;
                    fArr[4] = f10;
                    float f11 = fVar2.f14043k;
                    fArr[5] = f11;
                    fArr[6] = 0.0f;
                    fArr[7] = f11;
                    matrix.mapPoints(fArr);
                    Path path = (Path) obj2;
                    path.reset();
                    path.moveTo(fArr[0], fArr[1]);
                    path.lineTo(fArr[2], fArr[3]);
                    path.lineTo(fArr[4], fArr[5]);
                    path.lineTo(fArr[6], fArr[7]);
                    path.lineTo(fArr[0], fArr[1]);
                    path.close();
                    canvas.drawPath(path, aVar2);
                    return;
                }
                return;
        }
    }
}
