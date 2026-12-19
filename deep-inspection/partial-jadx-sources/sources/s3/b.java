package s3;

import android.animation.Animator;
import android.animation.AnimatorInflater;
import android.animation.AnimatorSet;
import android.content.Context;
import android.content.res.ColorStateList;
import android.content.res.Resources;
import android.content.res.TypedArray;
import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.PorterDuff;
import android.graphics.Rect;
import android.graphics.drawable.Animatable;
import android.graphics.drawable.AnimatedVectorDrawable;
import android.graphics.drawable.Drawable;
import android.util.AttributeSet;
import androidx.appcompat.widget.f3;
import java.io.IOException;
import java.util.ArrayList;
import org.xmlpull.v1.XmlPullParser;
import org.xmlpull.v1.XmlPullParserException;
import q0.p;

/* JADX INFO: loaded from: classes.dex */
public final class b extends d implements Animatable {

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final a f21930h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final Context f21931i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public androidx.appcompat.widget.e f21932j = null;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public ArrayList f21933k = null;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final g.c f21934l;

    public b(Context context) {
        g.c cVar = new g.c(this);
        this.f21934l = cVar;
        this.f21931i = context;
        this.f21930h = new a(cVar);
    }

    @Override // s3.d, android.graphics.drawable.Drawable
    public final void applyTheme(Resources.Theme theme) {
        Drawable drawable = this.f21936e;
        if (drawable != null) {
            s0.b.a(drawable, theme);
        }
    }

    @Override // android.graphics.drawable.Drawable
    public final boolean canApplyTheme() {
        Drawable drawable = this.f21936e;
        if (drawable != null) {
            return s0.b.b(drawable);
        }
        return false;
    }

    @Override // android.graphics.drawable.Drawable
    public final void draw(Canvas canvas) {
        Drawable drawable = this.f21936e;
        if (drawable != null) {
            drawable.draw(canvas);
            return;
        }
        a aVar = this.f21930h;
        aVar.f21926a.draw(canvas);
        if (aVar.f21927b.isStarted()) {
            invalidateSelf();
        }
    }

    @Override // android.graphics.drawable.Drawable
    public final int getAlpha() {
        Drawable drawable = this.f21936e;
        return drawable != null ? s0.a.a(drawable) : this.f21930h.f21926a.getAlpha();
    }

    @Override // android.graphics.drawable.Drawable
    public final int getChangingConfigurations() {
        Drawable drawable = this.f21936e;
        if (drawable != null) {
            return drawable.getChangingConfigurations();
        }
        int changingConfigurations = super.getChangingConfigurations();
        this.f21930h.getClass();
        return 0 | changingConfigurations;
    }

    @Override // android.graphics.drawable.Drawable
    public final ColorFilter getColorFilter() {
        Drawable drawable = this.f21936e;
        return drawable != null ? s0.b.c(drawable) : this.f21930h.f21926a.getColorFilter();
    }

    @Override // android.graphics.drawable.Drawable
    public final Drawable.ConstantState getConstantState() {
        if (this.f21936e != null) {
            return new f3(this.f21936e.getConstantState());
        }
        return null;
    }

    @Override // android.graphics.drawable.Drawable
    public final int getIntrinsicHeight() {
        Drawable drawable = this.f21936e;
        return drawable != null ? drawable.getIntrinsicHeight() : this.f21930h.f21926a.getIntrinsicHeight();
    }

    @Override // android.graphics.drawable.Drawable
    public final int getIntrinsicWidth() {
        Drawable drawable = this.f21936e;
        return drawable != null ? drawable.getIntrinsicWidth() : this.f21930h.f21926a.getIntrinsicWidth();
    }

    @Override // android.graphics.drawable.Drawable
    public final int getOpacity() {
        Drawable drawable = this.f21936e;
        return drawable != null ? drawable.getOpacity() : this.f21930h.f21926a.getOpacity();
    }

    @Override // android.graphics.drawable.Drawable
    public final void inflate(Resources resources, XmlPullParser xmlPullParser, AttributeSet attributeSet, Resources.Theme theme) throws XmlPullParserException, IOException {
        a aVar;
        Drawable drawable = this.f21936e;
        if (drawable != null) {
            s0.b.d(drawable, resources, xmlPullParser, attributeSet, theme);
            return;
        }
        int eventType = xmlPullParser.getEventType();
        int depth = xmlPullParser.getDepth() + 1;
        while (true) {
            aVar = this.f21930h;
            if (eventType == 1 || (xmlPullParser.getDepth() < depth && eventType == 3)) {
                break;
            }
            if (eventType == 2) {
                String name = xmlPullParser.getName();
                if ("animated-vector".equals(name)) {
                    TypedArray typedArrayX0 = k9.c.x0(resources, theme, attributeSet, gi.k.f12244n);
                    int resourceId = typedArrayX0.getResourceId(0, 0);
                    if (resourceId != 0) {
                        m mVar = new m();
                        ThreadLocal threadLocal = p.f20480a;
                        mVar.f21936e = q0.i.a(resources, resourceId, theme);
                        new l(mVar.f21936e.getConstantState());
                        mVar.f21998l = false;
                        mVar.setCallback(this.f21934l);
                        m mVar2 = aVar.f21926a;
                        if (mVar2 != null) {
                            mVar2.setCallback(null);
                        }
                        aVar.f21926a = mVar;
                    }
                    typedArrayX0.recycle();
                } else if ("target".equals(name)) {
                    TypedArray typedArrayObtainAttributes = resources.obtainAttributes(attributeSet, gi.k.f12245o);
                    String string = typedArrayObtainAttributes.getString(0);
                    int resourceId2 = typedArrayObtainAttributes.getResourceId(1, 0);
                    if (resourceId2 != 0) {
                        Context context = this.f21931i;
                        if (context == null) {
                            typedArrayObtainAttributes.recycle();
                            throw new IllegalStateException("Context can't be null when inflating animators");
                        }
                        Animator animatorLoadAnimator = AnimatorInflater.loadAnimator(context, resourceId2);
                        animatorLoadAnimator.setTarget(aVar.f21926a.f21994h.f21981b.f21979o.get(string));
                        if (aVar.f21928c == null) {
                            aVar.f21928c = new ArrayList();
                            aVar.f21929d = new androidx.collection.b();
                        }
                        aVar.f21928c.add(animatorLoadAnimator);
                        aVar.f21929d.put(animatorLoadAnimator, string);
                    }
                    typedArrayObtainAttributes.recycle();
                } else {
                    continue;
                }
            }
            eventType = xmlPullParser.next();
        }
        if (aVar.f21927b == null) {
            aVar.f21927b = new AnimatorSet();
        }
        aVar.f21927b.playTogether(aVar.f21928c);
    }

    @Override // android.graphics.drawable.Drawable
    public final boolean isAutoMirrored() {
        Drawable drawable = this.f21936e;
        return drawable != null ? s0.a.d(drawable) : this.f21930h.f21926a.isAutoMirrored();
    }

    @Override // android.graphics.drawable.Animatable
    public final boolean isRunning() {
        Drawable drawable = this.f21936e;
        return drawable != null ? ((AnimatedVectorDrawable) drawable).isRunning() : this.f21930h.f21927b.isRunning();
    }

    @Override // android.graphics.drawable.Drawable
    public final boolean isStateful() {
        Drawable drawable = this.f21936e;
        return drawable != null ? drawable.isStateful() : this.f21930h.f21926a.isStateful();
    }

    @Override // android.graphics.drawable.Drawable
    public final Drawable mutate() {
        Drawable drawable = this.f21936e;
        if (drawable != null) {
            drawable.mutate();
        }
        return this;
    }

    @Override // android.graphics.drawable.Drawable
    public final void onBoundsChange(Rect rect) {
        Drawable drawable = this.f21936e;
        if (drawable != null) {
            drawable.setBounds(rect);
        } else {
            this.f21930h.f21926a.setBounds(rect);
        }
    }

    @Override // s3.d, android.graphics.drawable.Drawable
    public final boolean onLevelChange(int i6) {
        Drawable drawable = this.f21936e;
        return drawable != null ? drawable.setLevel(i6) : this.f21930h.f21926a.setLevel(i6);
    }

    @Override // android.graphics.drawable.Drawable
    public final boolean onStateChange(int[] iArr) {
        Drawable drawable = this.f21936e;
        return drawable != null ? drawable.setState(iArr) : this.f21930h.f21926a.setState(iArr);
    }

    @Override // android.graphics.drawable.Drawable
    public final void setAlpha(int i6) {
        Drawable drawable = this.f21936e;
        if (drawable != null) {
            drawable.setAlpha(i6);
        } else {
            this.f21930h.f21926a.setAlpha(i6);
        }
    }

    @Override // android.graphics.drawable.Drawable
    public final void setAutoMirrored(boolean z2) {
        Drawable drawable = this.f21936e;
        if (drawable != null) {
            s0.a.e(drawable, z2);
        } else {
            this.f21930h.f21926a.setAutoMirrored(z2);
        }
    }

    @Override // android.graphics.drawable.Drawable
    public final void setColorFilter(ColorFilter colorFilter) {
        Drawable drawable = this.f21936e;
        if (drawable != null) {
            drawable.setColorFilter(colorFilter);
        } else {
            this.f21930h.f21926a.setColorFilter(colorFilter);
        }
    }

    @Override // android.graphics.drawable.Drawable
    public final void setTint(int i6) {
        Drawable drawable = this.f21936e;
        if (drawable != null) {
            zn.a.h0(drawable, i6);
        } else {
            this.f21930h.f21926a.setTint(i6);
        }
    }

    @Override // android.graphics.drawable.Drawable
    public final void setTintList(ColorStateList colorStateList) {
        Drawable drawable = this.f21936e;
        if (drawable != null) {
            zn.a.i0(drawable, colorStateList);
        } else {
            this.f21930h.f21926a.setTintList(colorStateList);
        }
    }

    @Override // android.graphics.drawable.Drawable
    public final void setTintMode(PorterDuff.Mode mode) {
        Drawable drawable = this.f21936e;
        if (drawable != null) {
            zn.a.j0(drawable, mode);
        } else {
            this.f21930h.f21926a.setTintMode(mode);
        }
    }

    @Override // android.graphics.drawable.Drawable
    public final boolean setVisible(boolean z2, boolean z3) {
        Drawable drawable = this.f21936e;
        if (drawable != null) {
            return drawable.setVisible(z2, z3);
        }
        this.f21930h.f21926a.setVisible(z2, z3);
        return super.setVisible(z2, z3);
    }

    @Override // android.graphics.drawable.Animatable
    public final void start() {
        Drawable drawable = this.f21936e;
        if (drawable != null) {
            ((AnimatedVectorDrawable) drawable).start();
            return;
        }
        a aVar = this.f21930h;
        if (aVar.f21927b.isStarted()) {
            return;
        }
        aVar.f21927b.start();
        invalidateSelf();
    }

    @Override // android.graphics.drawable.Animatable
    public final void stop() {
        Drawable drawable = this.f21936e;
        if (drawable != null) {
            ((AnimatedVectorDrawable) drawable).stop();
        } else {
            this.f21930h.f21927b.end();
        }
    }

    @Override // android.graphics.drawable.Drawable
    public final void inflate(Resources resources, XmlPullParser xmlPullParser, AttributeSet attributeSet) throws XmlPullParserException, IOException {
        inflate(resources, xmlPullParser, attributeSet, null);
    }
}
