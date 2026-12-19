package s3;

import android.content.res.ColorStateList;
import android.content.res.Resources;
import android.content.res.TypedArray;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffColorFilter;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.util.AttributeSet;
import android.util.Log;
import android.util.TypedValue;
import com.android.systemui.shared.launcher.ViewCompat;
import java.io.IOException;
import java.util.ArrayDeque;
import org.xmlpull.v1.XmlPullParser;
import org.xmlpull.v1.XmlPullParserException;

/* JADX INFO: loaded from: classes.dex */
public final class m extends d {

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public static final PorterDuff.Mode f21993p = PorterDuff.Mode.SRC_IN;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public k f21994h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public PorterDuffColorFilter f21995i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public ColorFilter f21996j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public boolean f21997k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public boolean f21998l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final float[] f21999m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final Matrix f22000n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final Rect f22001o;

    public m() {
        this.f21998l = true;
        this.f21999m = new float[9];
        this.f22000n = new Matrix();
        this.f22001o = new Rect();
        this.f21994h = new k();
    }

    public final PorterDuffColorFilter a(ColorStateList colorStateList, PorterDuff.Mode mode) {
        if (colorStateList == null || mode == null) {
            return null;
        }
        return new PorterDuffColorFilter(colorStateList.getColorForState(getState(), 0), mode);
    }

    @Override // android.graphics.drawable.Drawable
    public final boolean canApplyTheme() {
        Drawable drawable = this.f21936e;
        if (drawable == null) {
            return false;
        }
        s0.b.b(drawable);
        return false;
    }

    /* JADX WARN: Code duplicated, block: B:40:0x00bd  */
    @Override // android.graphics.drawable.Drawable
    public final void draw(Canvas canvas) {
        Paint paint;
        Drawable drawable = this.f21936e;
        if (drawable != null) {
            drawable.draw(canvas);
            return;
        }
        Rect rect = this.f22001o;
        copyBounds(rect);
        if (rect.width() <= 0 || rect.height() <= 0) {
            return;
        }
        ColorFilter colorFilter = this.f21996j;
        if (colorFilter == null) {
            colorFilter = this.f21995i;
        }
        Matrix matrix = this.f22000n;
        canvas.getMatrix(matrix);
        float[] fArr = this.f21999m;
        matrix.getValues(fArr);
        float fAbs = Math.abs(fArr[0]);
        float fAbs2 = Math.abs(fArr[4]);
        float fAbs3 = Math.abs(fArr[1]);
        float fAbs4 = Math.abs(fArr[3]);
        if (fAbs3 != 0.0f || fAbs4 != 0.0f) {
            fAbs = 1.0f;
            fAbs2 = 1.0f;
        }
        int iWidth = (int) (rect.width() * fAbs);
        int iHeight = (int) (rect.height() * fAbs2);
        int iMin = Math.min(ViewCompat.DRAG_FLAG_REQUEST_SURFACE_FOR_RETURN_ANIMATION, iWidth);
        int iMin2 = Math.min(ViewCompat.DRAG_FLAG_REQUEST_SURFACE_FOR_RETURN_ANIMATION, iHeight);
        if (iMin <= 0 || iMin2 <= 0) {
            return;
        }
        int iSave = canvas.save();
        canvas.translate(rect.left, rect.top);
        if (isAutoMirrored() && s0.c.a(this) == 1) {
            canvas.translate(rect.width(), 0.0f);
            canvas.scale(-1.0f, 1.0f);
        }
        rect.offsetTo(0, 0);
        k kVar = this.f21994h;
        Bitmap bitmap = kVar.f21985f;
        if (bitmap == null) {
            kVar.f21985f = Bitmap.createBitmap(iMin, iMin2, Bitmap.Config.ARGB_8888);
            kVar.f21990k = true;
        } else {
            if (!(iMin == bitmap.getWidth() && iMin2 == kVar.f21985f.getHeight())) {
                kVar.f21985f = Bitmap.createBitmap(iMin, iMin2, Bitmap.Config.ARGB_8888);
                kVar.f21990k = true;
            }
        }
        if (this.f21998l) {
            k kVar2 = this.f21994h;
            if (!(!kVar2.f21990k && kVar2.f21986g == kVar2.f21982c && kVar2.f21987h == kVar2.f21983d && kVar2.f21989j == kVar2.f21984e && kVar2.f21988i == kVar2.f21981b.getRootAlpha())) {
                k kVar3 = this.f21994h;
                kVar3.f21985f.eraseColor(0);
                Canvas canvas2 = new Canvas(kVar3.f21985f);
                j jVar = kVar3.f21981b;
                jVar.a(jVar.f21971g, j.f21964p, canvas2, iMin, iMin2);
                k kVar4 = this.f21994h;
                kVar4.f21986g = kVar4.f21982c;
                kVar4.f21987h = kVar4.f21983d;
                kVar4.f21988i = kVar4.f21981b.getRootAlpha();
                kVar4.f21989j = kVar4.f21984e;
                kVar4.f21990k = false;
            }
        } else {
            k kVar5 = this.f21994h;
            kVar5.f21985f.eraseColor(0);
            Canvas canvas3 = new Canvas(kVar5.f21985f);
            j jVar2 = kVar5.f21981b;
            jVar2.a(jVar2.f21971g, j.f21964p, canvas3, iMin, iMin2);
        }
        k kVar6 = this.f21994h;
        if ((kVar6.f21981b.getRootAlpha() < 255) || colorFilter != null) {
            if (kVar6.f21991l == null) {
                Paint paint2 = new Paint();
                kVar6.f21991l = paint2;
                paint2.setFilterBitmap(true);
            }
            kVar6.f21991l.setAlpha(kVar6.f21981b.getRootAlpha());
            kVar6.f21991l.setColorFilter(colorFilter);
            paint = kVar6.f21991l;
        } else {
            paint = null;
        }
        canvas.drawBitmap(kVar6.f21985f, (Rect) null, rect, paint);
        canvas.restoreToCount(iSave);
    }

    @Override // android.graphics.drawable.Drawable
    public final int getAlpha() {
        Drawable drawable = this.f21936e;
        return drawable != null ? s0.a.a(drawable) : this.f21994h.f21981b.getRootAlpha();
    }

    @Override // android.graphics.drawable.Drawable
    public final int getChangingConfigurations() {
        Drawable drawable = this.f21936e;
        if (drawable != null) {
            return drawable.getChangingConfigurations();
        }
        return this.f21994h.getChangingConfigurations() | super.getChangingConfigurations();
    }

    @Override // android.graphics.drawable.Drawable
    public final ColorFilter getColorFilter() {
        Drawable drawable = this.f21936e;
        return drawable != null ? s0.b.c(drawable) : this.f21996j;
    }

    @Override // android.graphics.drawable.Drawable
    public final Drawable.ConstantState getConstantState() {
        if (this.f21936e != null) {
            return new l(this.f21936e.getConstantState());
        }
        this.f21994h.f21980a = getChangingConfigurations();
        return this.f21994h;
    }

    @Override // android.graphics.drawable.Drawable
    public final int getIntrinsicHeight() {
        Drawable drawable = this.f21936e;
        return drawable != null ? drawable.getIntrinsicHeight() : (int) this.f21994h.f21981b.f21973i;
    }

    @Override // android.graphics.drawable.Drawable
    public final int getIntrinsicWidth() {
        Drawable drawable = this.f21936e;
        return drawable != null ? drawable.getIntrinsicWidth() : (int) this.f21994h.f21981b.f21972h;
    }

    @Override // android.graphics.drawable.Drawable
    public final int getOpacity() {
        Drawable drawable = this.f21936e;
        if (drawable != null) {
            return drawable.getOpacity();
        }
        return -3;
    }

    @Override // android.graphics.drawable.Drawable
    public final void inflate(Resources resources, XmlPullParser xmlPullParser, AttributeSet attributeSet) throws XmlPullParserException, IOException {
        Drawable drawable = this.f21936e;
        if (drawable != null) {
            drawable.inflate(resources, xmlPullParser, attributeSet);
        } else {
            inflate(resources, xmlPullParser, attributeSet, null);
        }
    }

    @Override // android.graphics.drawable.Drawable
    public final void invalidateSelf() {
        Drawable drawable = this.f21936e;
        if (drawable != null) {
            drawable.invalidateSelf();
        } else {
            super.invalidateSelf();
        }
    }

    @Override // android.graphics.drawable.Drawable
    public final boolean isAutoMirrored() {
        Drawable drawable = this.f21936e;
        return drawable != null ? s0.a.d(drawable) : this.f21994h.f21984e;
    }

    @Override // android.graphics.drawable.Drawable
    public final boolean isStateful() {
        ColorStateList colorStateList;
        Drawable drawable = this.f21936e;
        if (drawable != null) {
            return drawable.isStateful();
        }
        if (!super.isStateful()) {
            k kVar = this.f21994h;
            if (kVar != null) {
                j jVar = kVar.f21981b;
                if (jVar.f21978n == null) {
                    jVar.f21978n = Boolean.valueOf(jVar.f21971g.a());
                }
                if (jVar.f21978n.booleanValue() || ((colorStateList = this.f21994h.f21982c) != null && colorStateList.isStateful())) {
                }
            }
            return false;
        }
        return true;
    }

    @Override // android.graphics.drawable.Drawable
    public final Drawable mutate() {
        Drawable drawable = this.f21936e;
        if (drawable != null) {
            drawable.mutate();
            return this;
        }
        if (!this.f21997k && super.mutate() == this) {
            this.f21994h = new k(this.f21994h);
            this.f21997k = true;
        }
        return this;
    }

    @Override // android.graphics.drawable.Drawable
    public final void onBoundsChange(Rect rect) {
        Drawable drawable = this.f21936e;
        if (drawable != null) {
            drawable.setBounds(rect);
        }
    }

    @Override // android.graphics.drawable.Drawable
    public final boolean onStateChange(int[] iArr) {
        boolean z2;
        PorterDuff.Mode mode;
        Drawable drawable = this.f21936e;
        if (drawable != null) {
            return drawable.setState(iArr);
        }
        k kVar = this.f21994h;
        ColorStateList colorStateList = kVar.f21982c;
        if (colorStateList == null || (mode = kVar.f21983d) == null) {
            z2 = false;
        } else {
            this.f21995i = a(colorStateList, mode);
            invalidateSelf();
            z2 = true;
        }
        j jVar = kVar.f21981b;
        if (jVar.f21978n == null) {
            jVar.f21978n = Boolean.valueOf(jVar.f21971g.a());
        }
        if (jVar.f21978n.booleanValue()) {
            boolean zB = kVar.f21981b.f21971g.b(iArr);
            kVar.f21990k |= zB;
            if (zB) {
                invalidateSelf();
                return true;
            }
        }
        return z2;
    }

    @Override // android.graphics.drawable.Drawable
    public final void scheduleSelf(Runnable runnable, long j10) {
        Drawable drawable = this.f21936e;
        if (drawable != null) {
            drawable.scheduleSelf(runnable, j10);
        } else {
            super.scheduleSelf(runnable, j10);
        }
    }

    @Override // android.graphics.drawable.Drawable
    public final void setAlpha(int i6) {
        Drawable drawable = this.f21936e;
        if (drawable != null) {
            drawable.setAlpha(i6);
        } else if (this.f21994h.f21981b.getRootAlpha() != i6) {
            this.f21994h.f21981b.setRootAlpha(i6);
            invalidateSelf();
        }
    }

    @Override // android.graphics.drawable.Drawable
    public final void setAutoMirrored(boolean z2) {
        Drawable drawable = this.f21936e;
        if (drawable != null) {
            s0.a.e(drawable, z2);
        } else {
            this.f21994h.f21984e = z2;
        }
    }

    @Override // android.graphics.drawable.Drawable
    public final void setColorFilter(ColorFilter colorFilter) {
        Drawable drawable = this.f21936e;
        if (drawable != null) {
            drawable.setColorFilter(colorFilter);
        } else {
            this.f21996j = colorFilter;
            invalidateSelf();
        }
    }

    @Override // android.graphics.drawable.Drawable
    public final void setTint(int i6) {
        Drawable drawable = this.f21936e;
        if (drawable != null) {
            zn.a.h0(drawable, i6);
        } else {
            setTintList(ColorStateList.valueOf(i6));
        }
    }

    @Override // android.graphics.drawable.Drawable
    public final void setTintList(ColorStateList colorStateList) {
        Drawable drawable = this.f21936e;
        if (drawable != null) {
            s0.b.h(drawable, colorStateList);
            return;
        }
        k kVar = this.f21994h;
        if (kVar.f21982c != colorStateList) {
            kVar.f21982c = colorStateList;
            this.f21995i = a(colorStateList, kVar.f21983d);
            invalidateSelf();
        }
    }

    @Override // android.graphics.drawable.Drawable
    public final void setTintMode(PorterDuff.Mode mode) {
        Drawable drawable = this.f21936e;
        if (drawable != null) {
            s0.b.i(drawable, mode);
            return;
        }
        k kVar = this.f21994h;
        if (kVar.f21983d != mode) {
            kVar.f21983d = mode;
            this.f21995i = a(kVar.f21982c, mode);
            invalidateSelf();
        }
    }

    @Override // android.graphics.drawable.Drawable
    public final boolean setVisible(boolean z2, boolean z3) {
        Drawable drawable = this.f21936e;
        return drawable != null ? drawable.setVisible(z2, z3) : super.setVisible(z2, z3);
    }

    @Override // android.graphics.drawable.Drawable
    public final void unscheduleSelf(Runnable runnable) {
        Drawable drawable = this.f21936e;
        if (drawable != null) {
            drawable.unscheduleSelf(runnable);
        } else {
            super.unscheduleSelf(runnable);
        }
    }

    @Override // android.graphics.drawable.Drawable
    public final void inflate(Resources resources, XmlPullParser xmlPullParser, AttributeSet attributeSet, Resources.Theme theme) throws XmlPullParserException, IOException {
        ColorStateList colorStateListA;
        j jVar;
        boolean z2;
        int i6;
        char c3;
        Drawable drawable = this.f21936e;
        if (drawable != null) {
            s0.b.d(drawable, resources, xmlPullParser, attributeSet, theme);
            return;
        }
        k kVar = this.f21994h;
        kVar.f21981b = new j();
        TypedArray typedArrayX0 = k9.c.x0(resources, theme, attributeSet, gi.k.f12240j);
        k kVar2 = this.f21994h;
        j jVar2 = kVar2.f21981b;
        int iY = k9.c.Y(typedArrayX0, xmlPullParser, "tintMode", 6, -1);
        PorterDuff.Mode mode = PorterDuff.Mode.SRC_IN;
        int i10 = 3;
        if (iY == 3) {
            mode = PorterDuff.Mode.SRC_OVER;
        } else if (iY != 5) {
            if (iY != 9) {
                switch (iY) {
                    case 14:
                        mode = PorterDuff.Mode.MULTIPLY;
                        break;
                    case 15:
                        mode = PorterDuff.Mode.SCREEN;
                        break;
                    case 16:
                        mode = PorterDuff.Mode.ADD;
                        break;
                }
            } else {
                mode = PorterDuff.Mode.SRC_ATOP;
            }
        }
        kVar2.f21983d = mode;
        boolean z3 = false;
        if (k9.c.h0(xmlPullParser, "tint")) {
            TypedValue typedValue = new TypedValue();
            typedArrayX0.getValue(1, typedValue);
            int i11 = typedValue.type;
            if (i11 == 2) {
                throw new UnsupportedOperationException("Failed to resolve attribute at index 1: " + typedValue);
            }
            if (i11 >= 28 && i11 <= 31) {
                colorStateListA = ColorStateList.valueOf(typedValue.data);
            } else {
                Resources resources2 = typedArrayX0.getResources();
                int resourceId = typedArrayX0.getResourceId(1, 0);
                ThreadLocal threadLocal = q0.b.f20457a;
                try {
                    colorStateListA = q0.b.a(resources2, resources2.getXml(resourceId), theme);
                } catch (Exception e3) {
                    Log.e("CSLCompat", "Failed to inflate ColorStateList.", e3);
                    colorStateListA = null;
                }
            }
        } else {
            colorStateListA = null;
        }
        if (colorStateListA != null) {
            kVar2.f21982c = colorStateListA;
        }
        boolean z9 = kVar2.f21984e;
        if (k9.c.h0(xmlPullParser, "autoMirrored")) {
            z9 = typedArrayX0.getBoolean(5, z9);
        }
        kVar2.f21984e = z9;
        jVar2.f21974j = k9.c.X(typedArrayX0, xmlPullParser, "viewportWidth", 7, jVar2.f21974j);
        float fX = k9.c.X(typedArrayX0, xmlPullParser, "viewportHeight", 8, jVar2.f21975k);
        jVar2.f21975k = fX;
        if (jVar2.f21974j <= 0.0f) {
            throw new XmlPullParserException(typedArrayX0.getPositionDescription() + "<vector> tag requires viewportWidth > 0");
        }
        if (fX > 0.0f) {
            jVar2.f21972h = typedArrayX0.getDimension(3, jVar2.f21972h);
            float dimension = typedArrayX0.getDimension(2, jVar2.f21973i);
            jVar2.f21973i = dimension;
            if (jVar2.f21972h <= 0.0f) {
                throw new XmlPullParserException(typedArrayX0.getPositionDescription() + "<vector> tag requires width > 0");
            }
            if (dimension > 0.0f) {
                jVar2.setAlpha(k9.c.X(typedArrayX0, xmlPullParser, "alpha", 4, jVar2.getAlpha()));
                String string = typedArrayX0.getString(0);
                if (string != null) {
                    jVar2.f21977m = string;
                    jVar2.f21979o.put(string, jVar2);
                }
                typedArrayX0.recycle();
                kVar.f21980a = getChangingConfigurations();
                kVar.f21990k = true;
                k kVar3 = this.f21994h;
                j jVar3 = kVar3.f21981b;
                ArrayDeque arrayDeque = new ArrayDeque();
                arrayDeque.push(jVar3.f21971g);
                int eventType = xmlPullParser.getEventType();
                int depth = xmlPullParser.getDepth() + 1;
                boolean z10 = true;
                for (int i12 = 1; eventType != i12 && (xmlPullParser.getDepth() >= depth || eventType != i10); i12 = 1) {
                    if (eventType == 2) {
                        String name = xmlPullParser.getName();
                        g gVar = (g) arrayDeque.peek();
                        boolean zEquals = "path".equals(name);
                        androidx.collection.b bVar = jVar3.f21979o;
                        jVar = jVar3;
                        if (zEquals) {
                            f fVar = new f();
                            TypedArray typedArrayX1 = k9.c.x0(resources, theme, attributeSet, gi.k.f12242l);
                            if (k9.c.h0(xmlPullParser, "pathData")) {
                                String string2 = typedArrayX1.getString(0);
                                if (string2 != null) {
                                    fVar.f21961b = string2;
                                }
                                String string3 = typedArrayX1.getString(2);
                                if (string3 != null) {
                                    fVar.f21960a = tm.a.q(string3);
                                }
                                fVar.f21939g = k9.c.W(typedArrayX1, xmlPullParser, theme, "fillColor", 1);
                                fVar.f21941i = k9.c.X(typedArrayX1, xmlPullParser, "fillAlpha", 12, fVar.f21941i);
                                int iY2 = k9.c.Y(typedArrayX1, xmlPullParser, "strokeLineCap", 8, -1);
                                Paint.Cap cap = fVar.f21945m;
                                if (iY2 == 0) {
                                    cap = Paint.Cap.BUTT;
                                } else if (iY2 == 1) {
                                    cap = Paint.Cap.ROUND;
                                } else if (iY2 == 2) {
                                    cap = Paint.Cap.SQUARE;
                                }
                                fVar.f21945m = cap;
                                int iY3 = k9.c.Y(typedArrayX1, xmlPullParser, "strokeLineJoin", 9, -1);
                                Paint.Join join = fVar.f21946n;
                                if (iY3 == 0) {
                                    join = Paint.Join.MITER;
                                } else if (iY3 == 1) {
                                    join = Paint.Join.ROUND;
                                } else if (iY3 == 2) {
                                    join = Paint.Join.BEVEL;
                                }
                                fVar.f21946n = join;
                                fVar.f21947o = k9.c.X(typedArrayX1, xmlPullParser, "strokeMiterLimit", 10, fVar.f21947o);
                                fVar.f21937e = k9.c.W(typedArrayX1, xmlPullParser, theme, "strokeColor", 3);
                                fVar.f21940h = k9.c.X(typedArrayX1, xmlPullParser, "strokeAlpha", 11, fVar.f21940h);
                                fVar.f21938f = k9.c.X(typedArrayX1, xmlPullParser, "strokeWidth", 4, fVar.f21938f);
                                fVar.f21943k = k9.c.X(typedArrayX1, xmlPullParser, "trimPathEnd", 6, fVar.f21943k);
                                fVar.f21944l = k9.c.X(typedArrayX1, xmlPullParser, "trimPathOffset", 7, fVar.f21944l);
                                fVar.f21942j = k9.c.X(typedArrayX1, xmlPullParser, "trimPathStart", 5, fVar.f21942j);
                                fVar.f21962c = k9.c.Y(typedArrayX1, xmlPullParser, "fillType", 13, fVar.f21962c);
                            }
                            typedArrayX1.recycle();
                            gVar.f21949b.add(fVar);
                            if (fVar.getPathName() != null) {
                                bVar.put(fVar.getPathName(), fVar);
                            }
                            kVar3.f21980a |= fVar.f21963d;
                            z2 = false;
                            c3 = 5;
                            z10 = false;
                        } else {
                            depth = depth;
                            if ("clip-path".equals(name)) {
                                e eVar = new e();
                                if (k9.c.h0(xmlPullParser, "pathData")) {
                                    TypedArray typedArrayX2 = k9.c.x0(resources, theme, attributeSet, gi.k.f12243m);
                                    String string4 = typedArrayX2.getString(0);
                                    if (string4 != null) {
                                        eVar.f21961b = string4;
                                    }
                                    String string5 = typedArrayX2.getString(1);
                                    if (string5 != null) {
                                        eVar.f21960a = tm.a.q(string5);
                                    }
                                    eVar.f21962c = k9.c.Y(typedArrayX2, xmlPullParser, "fillType", 2, 0);
                                    typedArrayX2.recycle();
                                }
                                gVar.f21949b.add(eVar);
                                if (eVar.getPathName() != null) {
                                    bVar.put(eVar.getPathName(), eVar);
                                }
                                kVar3.f21980a |= eVar.f21963d;
                            } else if ("group".equals(name)) {
                                g gVar2 = new g();
                                TypedArray typedArrayX3 = k9.c.x0(resources, theme, attributeSet, gi.k.f12241k);
                                c3 = 5;
                                gVar2.f21950c = k9.c.X(typedArrayX3, xmlPullParser, "rotation", 5, gVar2.f21950c);
                                gVar2.f21951d = typedArrayX3.getFloat(1, gVar2.f21951d);
                                gVar2.f21952e = typedArrayX3.getFloat(2, gVar2.f21952e);
                                gVar2.f21953f = k9.c.X(typedArrayX3, xmlPullParser, "scaleX", 3, gVar2.f21953f);
                                gVar2.f21954g = k9.c.X(typedArrayX3, xmlPullParser, "scaleY", 4, gVar2.f21954g);
                                gVar2.f21955h = k9.c.X(typedArrayX3, xmlPullParser, "translateX", 6, gVar2.f21955h);
                                gVar2.f21956i = k9.c.X(typedArrayX3, xmlPullParser, "translateY", 7, gVar2.f21956i);
                                z2 = false;
                                String string6 = typedArrayX3.getString(0);
                                if (string6 != null) {
                                    gVar2.f21959l = string6;
                                }
                                gVar2.c();
                                typedArrayX3.recycle();
                                gVar.f21949b.add(gVar2);
                                arrayDeque.push(gVar2);
                                if (gVar2.getGroupName() != null) {
                                    bVar.put(gVar2.getGroupName(), gVar2);
                                }
                                kVar3.f21980a = gVar2.f21958k | kVar3.f21980a;
                            }
                            z2 = false;
                            c3 = 5;
                        }
                        i6 = 3;
                    } else {
                        jVar = jVar3;
                        depth = depth;
                        z2 = z3;
                        i6 = 3;
                        if (eventType == 3 && "group".equals(xmlPullParser.getName())) {
                            arrayDeque.pop();
                        }
                    }
                    eventType = xmlPullParser.next();
                    i10 = i6;
                    z3 = z2;
                    jVar3 = jVar;
                    depth = depth;
                }
                if (!z10) {
                    this.f21995i = a(kVar.f21982c, kVar.f21983d);
                    return;
                }
                throw new XmlPullParserException("no path defined");
            }
            throw new XmlPullParserException(typedArrayX0.getPositionDescription() + "<vector> tag requires height > 0");
        }
        throw new XmlPullParserException(typedArrayX0.getPositionDescription() + "<vector> tag requires viewportHeight > 0");
    }

    public m(k kVar) {
        this.f21998l = true;
        this.f21999m = new float[9];
        this.f22000n = new Matrix();
        this.f22001o = new Rect();
        this.f21994h = kVar;
        this.f21995i = a(kVar.f21982c, kVar.f21983d);
    }
}
